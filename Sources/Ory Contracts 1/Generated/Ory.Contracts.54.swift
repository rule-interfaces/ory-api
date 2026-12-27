import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import Ory_Types

extension OryContracts1.Oauth2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Auth: Auth.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: OryContracts1.Oauth2.Auth.Request.GetQuery
            ) async throws(Ory.Failure) -> HTTP.Reply.Message<OryContracts1.Oauth2.Auth.Reply.GetHeaders, OryContracts1.Oauth2.Auth.Reply.GetReply>
        }
    }
}

extension OryContracts1.Oauth2.Auth: HTTP.Interface {}

extension OryContracts1.Oauth2.Auth.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "oauth2/auth"
        HTTP.Query.form(OryContracts1.Oauth2.Auth.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OryContracts1.Oauth2.Auth.Reply.GetHeaders>, HTTP.Reply.Cases<OryContracts1.Oauth2.Auth.Reply.GetReply>>,
            Ory.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(OryContracts1.Oauth2.Auth.Reply.GetHeaders.self), OryContracts1.Oauth2.Auth.Reply.GetReply.coder, redirects: true), or: Ory.Failure.refusal)
    }
}

extension OryContracts1.Oauth2.Auth {
    public enum Request {}
}

extension OryContracts1.Oauth2.Auth.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var resource: [String]?
        public var responseType: String?
        public var clientId: String?
        public var redirectUri: String?
        public var scope: String?
        public var state: String?
        public var nonce: String?
        public var codeChallenge: String?
        public var codeChallengeMethod: String?
        public var responseMode: String?
        public var audience: String?
        public var prompt: String?
        public var maxAge: Int64?
        public var idTokenHint: String?
        public var loginHint: String?
        public var acrValues: String?
        public var uiLocales: String?
        public var display: String?
        public var request: String?
        public var requestUri: String?
        public var identitySchema: String?

        public init(
            resource: [String]? = nil,
            responseType: String? = nil,
            clientId: String? = nil,
            redirectUri: String? = nil,
            scope: String? = nil,
            state: String? = nil,
            nonce: String? = nil,
            codeChallenge: String? = nil,
            codeChallengeMethod: String? = nil,
            responseMode: String? = nil,
            audience: String? = nil,
            prompt: String? = nil,
            maxAge: Int64? = nil,
            idTokenHint: String? = nil,
            loginHint: String? = nil,
            acrValues: String? = nil,
            uiLocales: String? = nil,
            display: String? = nil,
            request: String? = nil,
            requestUri: String? = nil,
            identitySchema: String? = nil
        ) {
            self.resource = resource
            self.responseType = responseType
            self.clientId = clientId
            self.redirectUri = redirectUri
            self.scope = scope
            self.state = state
            self.nonce = nonce
            self.codeChallenge = codeChallenge
            self.codeChallengeMethod = codeChallengeMethod
            self.responseMode = responseMode
            self.audience = audience
            self.prompt = prompt
            self.maxAge = maxAge
            self.idTokenHint = idTokenHint
            self.loginHint = loginHint
            self.acrValues = acrValues
            self.uiLocales = uiLocales
            self.display = display
            self.request = request
            self.requestUri = requestUri
            self.identitySchema = identitySchema
        }
    }
}

extension OryContracts1.Oauth2.Auth {
    public enum Reply {}
}

extension OryContracts1.Oauth2.Auth.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension OryContracts1.Oauth2.Auth.Reply {
    public enum GetReply: Hashable, Sendable {
        case ok(String)
        case status302
        case status303
    }
}

extension OryContracts1.Oauth2.Auth.Reply.GetHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts1.Oauth2.Auth.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension OryContracts1.Oauth2.Auth.Reply.GetReply {
    static var coder: HTTP.Reply.Cases<OryContracts1.Oauth2.Auth.Reply.GetReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.Text().parse(&reply))
                case 302: .status302
                case 303: .status303
                default: throw .malformed
                }
            },
            writing: { (value: OryContracts1.Oauth2.Auth.Reply.GetReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.Text().serialize(value, into: &reply)
                case (.status302, 302): break
                case (.status303, 303): break
                default: throw .unprintable
                }
            }
        )
    }
}
