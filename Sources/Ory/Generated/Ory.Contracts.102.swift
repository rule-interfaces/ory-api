public import HTTP
public import HTTP_Router_Reply
public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path {
    public struct Schemas: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path {
    public var schemas: Ory.Path.Schemas { .init(contract: contract) }
}

extension Ory.Path.Schemas {
    public func list(perPage: Int64? = nil, page: Int64? = nil, pageSize: Int64? = nil, pageToken: String? = nil) async throws(Ory.Failure) -> [Ory.IdentitySchemaContainer] {
        try await self.contract.schemas.list(OryContracts2.Schemas.Request.ListQuery(perPage: perPage, page: page, pageSize: pageSize, pageToken: pageToken)).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Ory.Failure) -> HTTP.Reply.Message<OryContracts2.Schemas.Reply.ListHeaders, [Ory.IdentitySchemaContainer]> {
        try await self.contract.schemas.list(OryContracts2.Schemas.Request.ListQuery(perPage: perPage, page: page, pageSize: pageSize, pageToken: pageToken))
    }
}
