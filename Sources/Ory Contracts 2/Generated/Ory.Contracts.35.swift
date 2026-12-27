public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts2.SelfService {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Methods: Methods.Interface, Sendable {
        public protocol Interface {
            var saml: OryContracts2.SelfService.Methods.Saml { get }
        }
    }
}

extension OryContracts2.SelfService.Methods: HTTP.Interface {}
