public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Ory_Types

extension OryContracts2.SelfService.FedCm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Parameters: Parameters.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Ory.Failure) -> Ory.CreateFedcmFlowResponse
        }
    }
}

extension OryContracts2.SelfService.FedCm.Parameters: HTTP.Interface {}

extension OryContracts2.SelfService.FedCm.Parameters.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "self-service/fed-cm/parameters"
    }
}
