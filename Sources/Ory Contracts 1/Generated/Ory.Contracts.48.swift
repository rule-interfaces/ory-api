public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts1.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trust: Trust.Interface, Sendable {
        public protocol Interface {
            var grants: OryContracts1.Admin.Trust.Grants { get }
        }
    }
}

extension OryContracts1.Admin.Trust: HTTP.Interface {}
