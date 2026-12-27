public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts1.Admin.Trust {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Grants: Grants.Interface, Sendable {
        public protocol Interface {
            var jwtBearer: OryContracts1.Admin.Trust.Grants.JwtBearer { get }
        }
    }
}

extension OryContracts1.Admin.Trust.Grants: HTTP.Interface {}
