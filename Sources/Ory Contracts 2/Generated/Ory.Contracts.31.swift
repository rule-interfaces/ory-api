public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Ory_Types

extension OryContracts2.SelfService.Methods.Saml {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IdpInitiated: IdpInitiated.Interface, Sendable {
        public protocol Interface {
            func get(
                provider: String,
                _ query: OryContracts2.SelfService.Methods.Saml.IdpInitiated.Request.GetQuery
            ) async throws(Ory.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
        }
    }
}

extension OryContracts2.SelfService.Methods.Saml.IdpInitiated: HTTP.Interface {}

extension OryContracts2.SelfService.Methods.Saml.IdpInitiated.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "self-service/methods/saml/idp-initiated"
        \.provider
        HTTP.Query.form(OryContracts2.SelfService.Methods.Saml.IdpInitiated.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Ory.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing(), redirects: true), or: Ory.Failure.refusal)
    }
}

extension OryContracts2.SelfService.Methods.Saml.IdpInitiated {
    public enum Request {}
}

extension OryContracts2.SelfService.Methods.Saml.IdpInitiated.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var code: String

        public init(code: String) {
            self.code = code
        }
    }
}
