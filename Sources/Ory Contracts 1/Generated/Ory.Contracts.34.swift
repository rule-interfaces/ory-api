public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts1.Admin.Oauth2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Auth: Auth.Interface, Sendable {
        public protocol Interface {
            var requests: OryContracts1.Admin.Oauth2.Auth.Requests { get }
            var sessions: OryContracts1.Admin.Oauth2.Auth.Sessions { get }
        }
    }
}

extension OryContracts1.Admin.Oauth2.Auth: HTTP.Interface {}
