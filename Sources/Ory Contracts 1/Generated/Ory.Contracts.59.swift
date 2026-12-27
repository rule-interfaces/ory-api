public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Ory_Types

extension OryContracts1.Oauth2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revoke: Revoke.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OryContracts1.Oauth2.Revoke.Request.Create) async throws(Ory.Failure)
        }
    }
}

extension OryContracts1.Oauth2.Revoke: HTTP.Interface {}

extension OryContracts1.Oauth2.Revoke.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "oauth2/revoke"
        HTTP.Body.form(OryContracts1.Oauth2.Revoke.Request.Create.self)
    }
}

extension OryContracts1.Oauth2.Revoke {
    public enum Request {}
}

extension OryContracts1.Oauth2.Revoke.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var token: String
        public var clientAssertion: String?
        public var clientAssertionType: String?
        public var clientId: String?
        public var clientSecret: String?
        public var tokenTypeHint: String?

        public init(token: String, clientAssertion: String? = nil, clientAssertionType: String? = nil, clientId: String? = nil, clientSecret: String? = nil, tokenTypeHint: String? = nil) {
            self.token = token
            self.clientAssertion = clientAssertion
            self.clientAssertionType = clientAssertionType
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.tokenTypeHint = tokenTypeHint
        }
    }
}
