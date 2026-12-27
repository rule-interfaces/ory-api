public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Ory_Types

extension OryContracts1.Admin.Trust.Grants.JwtBearer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issuers: Issuers.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Request.ListQuery
            ) async throws(Ory.Failure) -> HTTP.Reply.Message<OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Reply.ListHeaders, [Ory.TrustedOAuth2JwtGrantIssuer]>
            func create(_ request: OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Request.Create) async throws(Ory.Failure) -> Ory.TrustedOAuth2JwtGrantIssuer
            func get(id: String) async throws(Ory.Failure) -> Ory.TrustedOAuth2JwtGrantIssuer
            func delete(id: String) async throws(Ory.Failure)
        }
    }
}

extension OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers: HTTP.Interface {}

extension OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/trust/grants/jwt-bearer/issuers"
        HTTP.Query.form(OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Reply.ListHeaders>, HTTP.Reply.JSON<[Ory.TrustedOAuth2JwtGrantIssuer].Codec>>,
            Ory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Reply.ListHeaders.self), HTTP.Reply.JSON([Ory.TrustedOAuth2JwtGrantIssuer].coder)),
            or: Ory.Failure.refusal
        )
    }
}

extension OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/trust/grants/jwt-bearer/issuers"
        HTTP.Body.json(OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Request.Create.self)
    }
}

extension OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/trust/grants/jwt-bearer/issuers"
        \.id
    }
}

extension OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/trust/grants/jwt-bearer/issuers"
        \.id
    }
}

extension OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers {
    public enum Request {}
}

extension OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var pageToken: String?
        public var issuer: String?

        public init(pageSize: Int64? = nil, pageToken: String? = nil, issuer: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.issuer = issuer
        }
    }
}

extension OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var issuer: String
        public var jwk: Ory.JsonWebKey
        public var scope: [String]
        public var allowAnySubject: Bool?
        public var subject: String?

        public init(expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, issuer: String, jwk: Ory.JsonWebKey, scope: [String], allowAnySubject: Bool? = nil, subject: String? = nil) {
            self.expiresAt = expiresAt
            self.issuer = issuer
            self.jwk = jwk
            self.scope = scope
            self.allowAnySubject = allowAnySubject
            self.subject = subject
        }
    }
}

extension OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers {
    public enum Reply {}
}

extension OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: String?

        public init(link: String? = nil) {
            self.link = link
        }
    }
}

extension OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Reply.ListHeaders {
    public static var names: [String] { ["link"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var link: String?

        public init(link: String? = nil) {
            self.link = link
        }
    }
}
