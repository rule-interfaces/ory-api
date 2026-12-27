public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WellKnown: WellKnown.Interface, Sendable {
        public protocol Interface {
            var changePassword: OryContracts1.WellKnown.ChangePassword { get }
            var jwksJson: OryContracts1.WellKnown.JwksJson { get }
            var openidConfiguration: OryContracts1.WellKnown.OpenidConfiguration { get }
            var webauthnJs: OryContracts1.WellKnown.WebauthnJs { get }
            var webauthn: OryContracts1.WellKnown.Webauthn { get }
        }
    }
}

extension OryContracts1.WellKnown: HTTP.Interface {}
