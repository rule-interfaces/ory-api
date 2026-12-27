public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Elements: Elements.Interface, Sendable {
        public protocol Interface {
            var configuration: OryContracts1.Elements.Configuration { get }
        }
    }
}

extension OryContracts1.Elements: HTTP.Interface {}
