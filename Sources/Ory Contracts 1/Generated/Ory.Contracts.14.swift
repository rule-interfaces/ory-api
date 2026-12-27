public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts1.Admin.Identities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct By: By.Interface, Sendable {
        public protocol Interface {
            var external: OryContracts1.Admin.Identities.By.External { get }
        }
    }
}

extension OryContracts1.Admin.Identities.By: HTTP.Interface {}
