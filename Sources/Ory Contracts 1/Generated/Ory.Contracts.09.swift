public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts1.Admin.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            var rotate: OryContracts1.Admin.Clients.Secrets.Rotate { get }
        }
    }
}

extension OryContracts1.Admin.Clients.Secrets: HTTP.Interface {}
