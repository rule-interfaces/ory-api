import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.Sessions {
    public struct Item: Sendable {
        package let contract: OryContracts.API
        package let id: String
    }
}

extension Ory.Path.Sessions {
    public func callAsFunction(_ id: String) -> Ory.Path.Sessions.Item { .init(contract: contract, id: id) }
}

extension Ory.Path.Sessions.Item {
    public func delete(xSessionToken: String? = nil, cookie: String? = nil) async throws(Ory.Failure) {
        try await self.contract.sessions.delete(id: self.id, OryContracts2.Sessions.Request.DeleteIdHeaders(xSessionToken: xSessionToken, cookie: cookie))
    }
}
