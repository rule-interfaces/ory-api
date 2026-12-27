public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Ory_Types

extension OryContracts1.WellKnown {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct JwksJson: JwksJson.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Ory.Failure) -> Ory.JsonWebKeySet
        }
    }
}

extension OryContracts1.WellKnown.JwksJson: HTTP.Interface {}

extension OryContracts1.WellKnown.JwksJson.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        ".well-known/jwks.json"
    }
}
