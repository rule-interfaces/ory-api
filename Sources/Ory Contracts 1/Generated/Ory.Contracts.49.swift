public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Admin: Admin.Interface, Sendable {
        public protocol Interface {
            var clients: OryContracts1.Admin.Clients { get }
            var courier: OryContracts1.Admin.Courier { get }
            var identities: OryContracts1.Admin.Identities { get }
            var keys: OryContracts1.Admin.Keys { get }
            var oauth2: OryContracts1.Admin.Oauth2 { get }
            var recovery: OryContracts1.Admin.Recovery { get }
            var relationTuples: OryContracts1.Admin.RelationTuples { get }
            var sessions: OryContracts1.Admin.Sessions { get }
            var testLoginFlows: OryContracts1.Admin.TestLoginFlows { get }
            var trust: OryContracts1.Admin.Trust { get }
        }
    }
}

extension OryContracts1.Admin: HTTP.Interface {}
