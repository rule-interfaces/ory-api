public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts1.Admin.Trust.Grants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct JwtBearer: JwtBearer.Interface, Sendable {
        public protocol Interface {
            var issuers: OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers { get }
        }
    }
}

extension OryContracts1.Admin.Trust.Grants.JwtBearer: HTTP.Interface {}
