public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts2.V2alpha1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Admin: Admin.Interface, Sendable {
        public protocol Interface {
            var apiKeys: OryContracts2.V2alpha1.Admin.ApiKeys { get }
            var importedApiKeys: OryContracts2.V2alpha1.Admin.ImportedApiKeys { get }
            var issuedApiKeys: OryContracts2.V2alpha1.Admin.IssuedApiKeys { get }
        }
    }
}

extension OryContracts2.V2alpha1.Admin: HTTP.Interface {}
