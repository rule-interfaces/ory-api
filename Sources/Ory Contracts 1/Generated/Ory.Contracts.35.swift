public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Ory_Types

extension OryContracts1.Admin.Oauth2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Introspect: Introspect.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OryContracts1.Admin.Oauth2.Introspect.Request.Create) async throws(Ory.Failure) -> Ory.IntrospectedOAuth2Token
        }
    }
}

extension OryContracts1.Admin.Oauth2.Introspect: HTTP.Interface {}

extension OryContracts1.Admin.Oauth2.Introspect.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/oauth2/introspect"
        HTTP.Body.form(OryContracts1.Admin.Oauth2.Introspect.Request.Create.self)
    }
}

extension OryContracts1.Admin.Oauth2.Introspect {
    public enum Request {}
}

extension OryContracts1.Admin.Oauth2.Introspect.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var token: String
        public var scope: String?
        public var tokenTypeHint: String?

        public init(token: String, scope: String? = nil, tokenTypeHint: String? = nil) {
            self.token = token
            self.scope = scope
            self.tokenTypeHint = tokenTypeHint
        }
    }
}
