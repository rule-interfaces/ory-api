public import HTTP
public import HTTP_Router_Reply
import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Sessions.Item {
    public struct Extend: Sendable {
        package let contract: OryContracts.API
        package let id: String
    }
}

extension Ory.Path.Admin.Sessions.Item {
    public var extend: Ory.Path.Admin.Sessions.Item.Extend { .init(contract: contract, id: id) }
}

extension Ory.Path.Admin.Sessions.Item.Extend {
    public func update() async throws(Ory.Failure) -> Ory.Session? { try await self.contract.admin.sessions.extend.update(id: self.id).body }

    public func updateReply() async throws(Ory.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Ory.Session?> { try await self.contract.admin.sessions.extend.update(id: self.id) }
}
