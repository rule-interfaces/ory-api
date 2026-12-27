public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Ory_Types

extension OryContracts1.Elements {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Ory.Failure) -> Ory.ElementsConfiguration
        }
    }
}

extension OryContracts1.Elements.Configuration: HTTP.Interface {}

extension OryContracts1.Elements.Configuration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "elements/configuration"
    }
}
