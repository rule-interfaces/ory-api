public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Ory_Types

extension OryContracts1.WellKnown {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webauthn: Webauthn.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Ory.Failure) -> Ory.WebAuthnRelatedOrigins
        }
    }
}

extension OryContracts1.WellKnown.Webauthn: HTTP.Interface {}

extension OryContracts1.WellKnown.Webauthn.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        ".well-known/webauthn"
    }
}
