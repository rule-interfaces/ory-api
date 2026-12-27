import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Ory_Types

extension OryContracts1.Oauth2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func create(_ headers: OryContracts1.Oauth2.Token.Request.CreateHeaders, _ request: OryContracts1.Oauth2.Token.Request.Create) async throws(Ory.Failure) -> Ory.OAuth2TokenExchange
        }
    }
}

extension OryContracts1.Oauth2.Token: HTTP.Interface {}

extension OryContracts1.Oauth2.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "oauth2/token"
        HTTP.Header.record(OryContracts1.Oauth2.Token.Request.CreateHeaders.self)
        HTTP.Body.form(OryContracts1.Oauth2.Token.Request.Create.self)
    }
}

extension OryContracts1.Oauth2.Token {
    public enum Request {}
}

extension OryContracts1.Oauth2.Token.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var dpoP: String?

        public init(dpoP: String? = nil) {
            self.dpoP = dpoP
        }
    }
}

extension OryContracts1.Oauth2.Token.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var grantType: String
        public var assertion: String?
        public var audience: String?
        public var clientAssertion: String?
        public var clientAssertionType: String?
        public var clientId: String?
        public var clientSecret: String?
        public var code: String?
        public var codeVerifier: String?
        public var deviceCode: String?
        public var password: String?
        public var redirectUri: String?
        public var refreshToken: String?
        public var resource: [String]?
        public var scope: String?
        public var username: String?

        public init(
            grantType: String,
            assertion: String? = nil,
            audience: String? = nil,
            clientAssertion: String? = nil,
            clientAssertionType: String? = nil,
            clientId: String? = nil,
            clientSecret: String? = nil,
            code: String? = nil,
            codeVerifier: String? = nil,
            deviceCode: String? = nil,
            password: String? = nil,
            redirectUri: String? = nil,
            refreshToken: String? = nil,
            resource: [String]? = nil,
            scope: String? = nil,
            username: String? = nil
        ) {
            self.grantType = grantType
            self.assertion = assertion
            self.audience = audience
            self.clientAssertion = clientAssertion
            self.clientAssertionType = clientAssertionType
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.code = code
            self.codeVerifier = codeVerifier
            self.deviceCode = deviceCode
            self.password = password
            self.redirectUri = redirectUri
            self.refreshToken = refreshToken
            self.resource = resource
            self.scope = scope
            self.username = username
        }
    }
}

extension OryContracts1.Oauth2.Token.Request.CreateHeaders {
    public static var names: [String] { ["DPoP"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(dpoP: values.dpoP)
    }

    public var values: Values { .init(dpoP: dpoP) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts1.Oauth2.Token.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("DPoP")
        public var dpoP: String?

        public init(dpoP: String? = nil) {
            self.dpoP = dpoP
        }
    }
}
