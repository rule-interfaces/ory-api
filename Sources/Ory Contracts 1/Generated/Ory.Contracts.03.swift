public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Ory_Types

extension OryContracts1.WellKnown {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OpenidConfiguration: OpenidConfiguration.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Ory.Failure) -> Ory.OidcConfiguration
        }
    }
}

extension OryContracts1.WellKnown.OpenidConfiguration: HTTP.Interface {}

extension OryContracts1.WellKnown.OpenidConfiguration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        ".well-known/openid-configuration"
    }
}
