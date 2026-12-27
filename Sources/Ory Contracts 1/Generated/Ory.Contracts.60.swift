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

extension OryContracts1.Oauth2.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logout: Logout.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: OryContracts1.Oauth2.Sessions.Logout.Request.GetQuery
            ) async throws(Ory.Failure) -> HTTP.Reply.Message<OryContracts1.Oauth2.Sessions.Logout.Reply.GetHeaders, OryContracts1.Oauth2.Sessions.Logout.Reply.GetReply>
        }
    }
}

extension OryContracts1.Oauth2.Sessions.Logout: HTTP.Interface {}

extension OryContracts1.Oauth2.Sessions.Logout.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "oauth2/sessions/logout"
        HTTP.Query.form(OryContracts1.Oauth2.Sessions.Logout.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OryContracts1.Oauth2.Sessions.Logout.Reply.GetHeaders>, HTTP.Reply.Cases<OryContracts1.Oauth2.Sessions.Logout.Reply.GetReply>>,
            Ory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(OryContracts1.Oauth2.Sessions.Logout.Reply.GetHeaders.self), OryContracts1.Oauth2.Sessions.Logout.Reply.GetReply.coder, redirects: true),
            or: Ory.Failure.refusal
        )
    }
}

extension OryContracts1.Oauth2.Sessions.Logout {
    public enum Request {}
}

extension OryContracts1.Oauth2.Sessions.Logout.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var idTokenHint: String?
        public var postLogoutRedirectUri: String?
        public var state: String?
        public var logoutVerifier: String?

        public init(idTokenHint: String? = nil, postLogoutRedirectUri: String? = nil, state: String? = nil, logoutVerifier: String? = nil) {
            self.idTokenHint = idTokenHint
            self.postLogoutRedirectUri = postLogoutRedirectUri
            self.state = state
            self.logoutVerifier = logoutVerifier
        }
    }
}

extension OryContracts1.Oauth2.Sessions.Logout {
    public enum Reply {}
}

extension OryContracts1.Oauth2.Sessions.Logout.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension OryContracts1.Oauth2.Sessions.Logout.Reply {
    public enum GetReply: Hashable, Sendable {
        case ok(String)
        case status302
    }
}

extension OryContracts1.Oauth2.Sessions.Logout.Reply.GetHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts1.Oauth2.Sessions.Logout.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension OryContracts1.Oauth2.Sessions.Logout.Reply.GetReply {
    static var coder: HTTP.Reply.Cases<OryContracts1.Oauth2.Sessions.Logout.Reply.GetReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.Text().parse(&reply))
                case 302: .status302
                default: throw .malformed
                }
            },
            writing: { (value: OryContracts1.Oauth2.Sessions.Logout.Reply.GetReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.Text().serialize(value, into: &reply)
                case (.status302, 302): break
                default: throw .unprintable
                }
            }
        )
    }
}
