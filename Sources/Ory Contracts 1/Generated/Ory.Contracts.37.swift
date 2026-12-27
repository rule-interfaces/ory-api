public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts1.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth2: Oauth2.Interface, Sendable {
        public protocol Interface {
            var auth: OryContracts1.Admin.Oauth2.Auth { get }
            var introspect: OryContracts1.Admin.Oauth2.Introspect { get }
            var tokens: OryContracts1.Admin.Oauth2.Tokens { get }
        }
    }
}

extension OryContracts1.Admin.Oauth2: HTTP.Interface {}
