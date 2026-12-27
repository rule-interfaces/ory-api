public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts1.Admin.Oauth2.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var consent: OryContracts1.Admin.Oauth2.Auth.Sessions.Consent { get }
            var login: OryContracts1.Admin.Oauth2.Auth.Sessions.Login { get }
        }
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Sessions: HTTP.Interface {}
