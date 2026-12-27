import Ory_Contracts_3
public import Ory_Types

extension Ory.Path {
    public struct Workspaces: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path {
    public var workspaces: Ory.Path.Workspaces { .init(contract: contract) }
}

extension Ory.Path.Workspaces {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Ory.Failure) -> Ory.ListWorkspaces {
        try await self.contract.workspaces.list(OryContracts3.Workspaces.Request.ListQuery(pageSize: pageSize, pageToken: pageToken))
    }

    public func create(name: String) async throws(Ory.Failure) -> Ory.Workspace { try await self.contract.workspaces.create(OryContracts3.Workspaces.Request.Create(name: name)) }
}
