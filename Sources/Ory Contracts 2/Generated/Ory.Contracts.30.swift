public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Ory_Types

extension OryContracts2.SelfService.Methods.Saml {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuthnRequest: AuthnRequest.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OryContracts2.SelfService.Methods.Saml.AuthnRequest.Request.GetQuery) async throws(Ory.Failure) -> String
        }
    }
}

extension OryContracts2.SelfService.Methods.Saml.AuthnRequest: HTTP.Interface {}

extension OryContracts2.SelfService.Methods.Saml.AuthnRequest.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "self-service/methods/saml/authn-request"
        HTTP.Query.form(OryContracts2.SelfService.Methods.Saml.AuthnRequest.Request.GetQuery.self)
    }
}

extension OryContracts2.SelfService.Methods.Saml.AuthnRequest {
    public enum Request {}
}

extension OryContracts2.SelfService.Methods.Saml.AuthnRequest.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}
