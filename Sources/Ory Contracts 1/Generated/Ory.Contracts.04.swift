public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Ory_Types

extension OryContracts1.WellKnown {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WebauthnJs: WebauthnJs.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Ory.Failure) -> String
        }
    }
}

extension OryContracts1.WellKnown.WebauthnJs: HTTP.Interface {}

extension OryContracts1.WellKnown.WebauthnJs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        ".well-known/ory/webauthn.js"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Ory.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Ory.Failure.refusal)
    }
}
