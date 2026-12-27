public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.Sessions {
    public struct Whoami: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Sessions {
    public var whoami: Ory.Path.Sessions.Whoami { .init(contract: contract) }
}

extension Ory.Path.Sessions.Whoami {
    public func get(_ query: OryContracts2.Sessions.Whoami.Request.GetQuery, _ headers: OryContracts2.Sessions.Whoami.Request.GetHeaders) async throws(Ory.Failure) -> Ory.Session {
        try await self.contract.sessions.whoami.get(query, headers)
    }
}
