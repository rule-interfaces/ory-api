public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts1.Admin.Oauth2.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Requests: Requests.Interface, Sendable {
        public protocol Interface {
            var consent: OryContracts1.Admin.Oauth2.Auth.Requests.Consent { get }
            var device: OryContracts1.Admin.Oauth2.Auth.Requests.Device { get }
            var login: OryContracts1.Admin.Oauth2.Auth.Requests.Login { get }
            var logout: OryContracts1.Admin.Oauth2.Auth.Requests.Logout { get }
        }
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Requests: HTTP.Interface {}
