public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth2: Oauth2.Interface, Sendable {
        public protocol Interface {
            var auth: OryContracts1.Oauth2.Auth { get }
            var device: OryContracts1.Oauth2.Device { get }
            var register: OryContracts1.Oauth2.Register { get }
            var revoke: OryContracts1.Oauth2.Revoke { get }
            var sessions: OryContracts1.Oauth2.Sessions { get }
            var token: OryContracts1.Oauth2.Token { get }
        }
    }
}

extension OryContracts1.Oauth2: HTTP.Interface {}
