public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts2.SelfService.Methods {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Saml: Saml.Interface, Sendable {
        public protocol Interface {
            var acs: OryContracts2.SelfService.Methods.Saml.Acs { get }
            var authnRequest: OryContracts2.SelfService.Methods.Saml.AuthnRequest { get }
            var idpInitiated: OryContracts2.SelfService.Methods.Saml.IdpInitiated { get }
            var `init`: OryContracts2.SelfService.Methods.Saml.Init { get }
            var metadata: OryContracts2.SelfService.Methods.Saml.Metadata { get }
        }
    }
}

extension OryContracts2.SelfService.Methods.Saml: HTTP.Interface {}
