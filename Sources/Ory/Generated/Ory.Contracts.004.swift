public import HTTP
public import HTTP_Router_Reply
import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.WellKnown {
    public struct ChangePassword: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.WellKnown {
    public var changePassword: Ory.Path.WellKnown.ChangePassword { .init(contract: contract) }
}

extension Ory.Path.WellKnown.ChangePassword {
    public func get() async throws(Ory.Failure) { _ = try await self.contract.wellKnown.changePassword.get() }

    public func getReply() async throws(Ory.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> { try await self.contract.wellKnown.changePassword.get() }
}
