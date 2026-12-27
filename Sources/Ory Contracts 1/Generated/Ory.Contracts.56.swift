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

extension OryContracts1.Oauth2.Device {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verify: Verify.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: OryContracts1.Oauth2.Device.Verify.Request.GetQuery
            ) async throws(Ory.Failure) -> HTTP.Reply.Message<OryContracts1.Oauth2.Device.Verify.Reply.GetHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension OryContracts1.Oauth2.Device.Verify: HTTP.Interface {}

extension OryContracts1.Oauth2.Device.Verify.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "oauth2/device/verify"
        HTTP.Query.form(OryContracts1.Oauth2.Device.Verify.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OryContracts1.Oauth2.Device.Verify.Reply.GetHeaders>, HTTP.Reply.Nothing>, Ory.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(OryContracts1.Oauth2.Device.Verify.Reply.GetHeaders.self), HTTP.Reply.Nothing(), redirects: true), or: Ory.Failure.refusal)
    }
}

extension OryContracts1.Oauth2.Device.Verify {
    public enum Request {}
}

extension OryContracts1.Oauth2.Device.Verify.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var userCode: String?
        public var clientId: String?
        public var deviceVerifier: String?
        public var loginVerifier: String?
        public var consentVerifier: String?

        public init(userCode: String? = nil, clientId: String? = nil, deviceVerifier: String? = nil, loginVerifier: String? = nil, consentVerifier: String? = nil) {
            self.userCode = userCode
            self.clientId = clientId
            self.deviceVerifier = deviceVerifier
            self.loginVerifier = loginVerifier
            self.consentVerifier = consentVerifier
        }
    }
}

extension OryContracts1.Oauth2.Device.Verify {
    public enum Reply {}
}

extension OryContracts1.Oauth2.Device.Verify.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension OryContracts1.Oauth2.Device.Verify.Reply.GetHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts1.Oauth2.Device.Verify.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
