public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import Ory_Types

extension OryContracts1.Admin.Oauth2.Auth.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Consent: Consent.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: OryContracts1.Admin.Oauth2.Auth.Sessions.Consent.Request.ListQuery
            ) async throws(Ory.Failure) -> HTTP.Reply.Message<OryContracts1.Admin.Oauth2.Auth.Sessions.Consent.Reply.ListHeaders, [Ory.OAuth2ConsentSession]>
            func delete(_ query: OryContracts1.Admin.Oauth2.Auth.Sessions.Consent.Request.DeleteQuery) async throws(Ory.Failure)
        }
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Sessions.Consent: HTTP.Interface {}

extension OryContracts1.Admin.Oauth2.Auth.Sessions.Consent.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/oauth2/auth/sessions/consent"
        HTTP.Query.form(OryContracts1.Admin.Oauth2.Auth.Sessions.Consent.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OryContracts1.Admin.Oauth2.Auth.Sessions.Consent.Reply.ListHeaders>, HTTP.Reply.JSON<[Ory.OAuth2ConsentSession].Codec>>,
            Ory.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(OryContracts1.Admin.Oauth2.Auth.Sessions.Consent.Reply.ListHeaders.self), HTTP.Reply.JSON([Ory.OAuth2ConsentSession].coder)), or: Ory.Failure.refusal)
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Sessions.Consent.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/oauth2/auth/sessions/consent"
        HTTP.Query.form(OryContracts1.Admin.Oauth2.Auth.Sessions.Consent.Request.DeleteQuery.self)
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Sessions.Consent {
    public enum Request {}
}

extension OryContracts1.Admin.Oauth2.Auth.Sessions.Consent.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var subject: String
        public var pageSize: Int64?
        public var pageToken: String?
        public var loginSessionId: String?

        public init(subject: String, pageSize: Int64? = nil, pageToken: String? = nil, loginSessionId: String? = nil) {
            self.subject = subject
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.loginSessionId = loginSessionId
        }
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Sessions.Consent.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var subject: String?
        public var client: String?
        public var consentRequestId: String?
        public var all: Bool?

        public init(subject: String? = nil, client: String? = nil, consentRequestId: String? = nil, all: Bool? = nil) {
            self.subject = subject
            self.client = client
            self.consentRequestId = consentRequestId
            self.all = all
        }
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Sessions.Consent {
    public enum Reply {}
}

extension OryContracts1.Admin.Oauth2.Auth.Sessions.Consent.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: String?

        public init(link: String? = nil) {
            self.link = link
        }
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Sessions.Consent.Reply.ListHeaders {
    public static var names: [String] { ["link"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts1.Admin.Oauth2.Auth.Sessions.Consent.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var link: String?

        public init(link: String? = nil) {
            self.link = link
        }
    }
}
