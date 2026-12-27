public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts2.SelfService {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FedCm: FedCm.Interface, Sendable {
        public protocol Interface {
            var parameters: OryContracts2.SelfService.FedCm.Parameters { get }
            var token: OryContracts2.SelfService.FedCm.Token { get }
        }
    }
}

extension OryContracts2.SelfService.FedCm: HTTP.Interface {}
