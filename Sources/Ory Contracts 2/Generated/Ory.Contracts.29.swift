import Coder_Macros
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
    public struct Acs: Acs.Interface, Sendable {
        public protocol Interface {
            func create(provider: String, _ request: OryContracts2.SelfService.Methods.Saml.Acs.Request.Create) async throws(Ory.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
        }
    }
}

extension OryContracts2.SelfService.Methods.Saml.Acs: HTTP.Interface {}

extension OryContracts2.SelfService.Methods.Saml.Acs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "self-service/methods/saml/acs"
        \.provider
        HTTP.Body.form(OryContracts2.SelfService.Methods.Saml.Acs.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Ory.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing(), redirects: true), or: Ory.Failure.refusal)
    }
}

extension OryContracts2.SelfService.Methods.Saml.Acs {
    public enum Request {}
}

extension OryContracts2.SelfService.Methods.Saml.Acs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("RelayState")
        public var relayState: String
        @Named("SAMLResponse")
        public var samlResponse: String

        public init(relayState: String, samlResponse: String) {
            self.relayState = relayState
            self.samlResponse = samlResponse
        }
    }
}
