public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON
public import Ory_Types

extension OryContracts1.Admin.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Extend: Extend.Interface, Sendable {
        public protocol Interface {
            func update(id: String) async throws(Ory.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Ory.Session?>
        }
    }
}

extension OryContracts1.Admin.Sessions.Extend: HTTP.Interface {}

extension OryContracts1.Admin.Sessions.Extend.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "admin/sessions"
        \.id
        "extend"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<Ory.Session.Codec>>>, Ory.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(Ory.Session.coder))), or: Ory.Failure.refusal)
    }
}
