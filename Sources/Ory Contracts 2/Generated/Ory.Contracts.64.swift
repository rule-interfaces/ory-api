public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2alpha1: V2alpha1.Interface, Sendable {
        public protocol Interface {
            var admin: OryContracts2.V2alpha1.Admin { get }
            var apiKeys: OryContracts2.V2alpha1.ApiKeys { get }
            var derivedKeys: OryContracts2.V2alpha1.DerivedKeys { get }
        }
    }
}

extension OryContracts2.V2alpha1: HTTP.Interface {}
