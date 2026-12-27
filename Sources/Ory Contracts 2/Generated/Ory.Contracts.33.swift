public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Ory_Types

extension OryContracts2.SelfService.Methods.Saml {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metadata: Metadata.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Ory.Failure) -> String
            func get(provider: String) async throws(Ory.Failure) -> String
        }
    }
}

extension OryContracts2.SelfService.Methods.Saml.Metadata: HTTP.Interface {}

extension OryContracts2.SelfService.Methods.Saml.Metadata.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "self-service/methods/saml/metadata"
    }
}

extension OryContracts2.SelfService.Methods.Saml.Metadata.GetProvider: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "self-service/methods/saml/metadata"
        \.provider
    }
}
