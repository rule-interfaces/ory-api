import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Ory
import Ory_Test_Support
import Testing

@Suite struct `Ory.API Tests` {}

extension `Ory.API Tests` {
    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func answering(
        _ status: IETF.RFC.`9110`.Status,
        _ body: Swift.String = "",
        headers: [IETF.RFC.`9110`.Field] = []
    ) -> Ory.Path {
        Ory.Path(
            Ory.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: .init(headers), content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    static func field(_ name: Swift.String, _ value: Swift.String) throws -> IETF.RFC.`9110`.Field {
        IETF.RFC.`9110`.Field(name: .init(unchecked: name), value: try .init(value))
    }

    @Test
    func `the examples of a token exchange are read`() async throws {
        let ory = Self.answering(
            .ok,
            #"{"access_token":"ory_at_TEpSNAWpN6S3g","expires_in":3599,"id_token":"eyJ","refresh_token":"ory_rt_CQt9COfvKvlcY","scope":"openid offline_access","token_type":"bearer","c_nonce_draft_00":"ERoq","c_nonce_expires_in_draft_00":3600}"#
        )
        let token = try await ory.oauth2.token.create(.init(), .init(grantType: "authorization_code"))

        #expect(token.expiresIn == 3599)
        #expect(token.scope == "openid offline_access")
        #expect(token.cNonceExpiresInDraft00 == 3600)
    }

    @Test
    func `the example of a token request is written as a form and read back`() throws {
        let call = Ory.API.Call.oauth2(
            .token(.create(.init(.init(), .init(grantType: "authorization_code", redirectUri: "https://app.example.com/oauth2/callback"))))
        )
        let sent = try Ory.API.router.request(for: call)

        #expect(sent.method == .post)
        #expect(sent.target.reference == "/oauth2/token")
        #expect(Self.text(sent.content) == "grant_type=authorization_code&redirect_uri=https%3A%2F%2Fapp.example.com%2Foauth2%2Fcallback")
        #expect(try Ory.API.Laws.reads(call))
    }

    @Test
    func `a page of identities gives the link to the next`() async throws {
        let link = #"</admin/identities?page_token=next>; rel="next""#
        let ory = Self.answering(.ok, "[]", headers: [try Self.field("Link", link)])
        let reply = try await ory.admin.identities.listReply()

        #expect(reply.headers.link == link)
    }

    @Test
    func `one step of a project leads to its tokens and to itself`() async throws {
        let ory = Self.answering(.noContent)
        try await ory.projects("p1").token("t1").delete()
        try await ory.projects("p1").delete()
    }

    @Test
    func `the authorize endpoint gives the address it redirects to`() async throws {
        let ory = Self.answering(.found, headers: [try Self.field("Location", "https://app.example.com/login?login_challenge=c")])
        let reply = try await ory.oauth2.auth.getReply(clientId: "client")

        #expect(reply.headers.location == "https://app.example.com/login?login_challenge=c")
    }

    @Test
    func `the script of WebAuthn is read as the text it is`() async throws {
        let ory = Self.answering(.ok, "window.ory = {}", headers: [try Self.field("Content-Type", "text/javascript; charset=UTF-8")])

        #expect(try await ory.wellKnown.webauthnJs.get() == "window.ory = {}")
    }

    @Test(
        arguments: [
            (
                #"{"error":{"code":401,"status":"Unauthorized","id":"session_inactive","reason":"No session was found","message":"The request could not be authorized"}}"#, "session_inactive",
                "No session was found"
            ),
            (#"{"error":{"code":403,"status":"Forbidden","message":"Access denied"}}"#, nil, "Access denied"),
            (#"{"error":"invalid_client","error_description":"Client authentication failed."}"#, "invalid_client", "Client authentication failed."),
            (#"{"code":5,"message":"key not found","details":[]}"#, nil, "key not found"),
            ("Bad Gateway", nil, nil),
        ] as [(Swift.String, Swift.String?, Swift.String?)]
    )
    func `a refusal gives Ory's code and words, and the reply itself`(body: Swift.String, code: Swift.String?, reason: Swift.String?) async {
        let ory = Self.answering(.unauthorized, body)
        let content = body.utf8.map(Byte.init(bitPattern:))

        await #expect(throws: Ory.Failure.refused(.unauthorized, code: code, reason: reason, content: content)) {
            _ = try await ory.sessions.whoami.get(.init(), .init())
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Ory.Failure.refused(.badRequest, code: "invalid_request", reason: "no token", content: [])
        var response = HTTP.Router.Response(status: .ok)
        try Ory.Failure.refusal.serialize(failure, into: &response)
        let content = response.content ?? []

        #expect(try Ory.Failure.refusal.parse(&response) == .refused(.badRequest, code: "invalid_request", reason: "no token", content: content))
    }

    @Test(arguments: [
        (Ory.API.Call.v2alpha1(.admin(.issuedApiKeys(.revoke(.init(keyId: "k1", .init()))))), "/v2alpha1/admin/issuedApiKeys/k1:revoke"),
        (Ory.API.Call.v2alpha1(.admin(.importedApiKeys(.get(.init(keyId: "k1"))))), "/v2alpha1/admin/importedApiKeys/k1"),
        (Ory.API.Call.sessions(.whoami(.get(.init(.init(), .init())))), "/sessions/whoami"),
        (Ory.API.Call.version(.get(.init())), "/version"),
    ])
    func `calls with similar addresses are each read back`(call: Ory.API.Call, reference: Swift.String) throws {
        #expect(try Ory.API.router.request(for: call).target.reference == reference)
        #expect(try Ory.API.Laws.reads(call))
    }
}
