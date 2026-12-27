public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts1.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recovery: Recovery.Interface, Sendable {
        public protocol Interface {
            var code: OryContracts1.Admin.Recovery.Code { get }
            var link: OryContracts1.Admin.Recovery.Link { get }
        }
    }
}

extension OryContracts1.Admin.Recovery: HTTP.Interface {}
