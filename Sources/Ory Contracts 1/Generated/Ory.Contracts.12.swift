public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts1.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Courier: Courier.Interface, Sendable {
        public protocol Interface {
            var messages: OryContracts1.Admin.Courier.Messages { get }
        }
    }
}

extension OryContracts1.Admin.Courier: HTTP.Interface {}
