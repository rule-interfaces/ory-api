public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts1.Oauth2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var logout: OryContracts1.Oauth2.Sessions.Logout { get }
        }
    }
}

extension OryContracts1.Oauth2.Sessions: HTTP.Interface {}
