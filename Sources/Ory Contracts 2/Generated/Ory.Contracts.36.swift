public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Ory_Types

extension OryContracts2.SelfService.Recovery {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Api: Api.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Ory.Failure) -> Ory.RecoveryFlow
        }
    }
}

extension OryContracts2.SelfService.Recovery.Api: HTTP.Interface {}

extension OryContracts2.SelfService.Recovery.Api.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "self-service/recovery/api"
    }
}
