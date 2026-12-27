public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SelfService: SelfService.Interface, Sendable {
        public protocol Interface {
            var errors: OryContracts2.SelfService.Errors { get }
            var fedCm: OryContracts2.SelfService.FedCm { get }
            var login: OryContracts2.SelfService.Login { get }
            var logout: OryContracts2.SelfService.Logout { get }
            var methods: OryContracts2.SelfService.Methods { get }
            var recovery: OryContracts2.SelfService.Recovery { get }
            var registration: OryContracts2.SelfService.Registration { get }
            var settings: OryContracts2.SelfService.Settings { get }
            var verification: OryContracts2.SelfService.Verification { get }
        }
    }
}

extension OryContracts2.SelfService: HTTP.Interface {}
