public import Ory_Contracts_3
public import Ory_Types

extension Ory.Path {
    public struct Version: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path {
    public var version: Ory.Path.Version { .init(contract: contract) }
}

extension Ory.Path.Version {
    public func get() async throws(Ory.Failure) -> OryContracts3.Version.Reply.Get { try await self.contract.version.get() }
}
