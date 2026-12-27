public import HTTP
public import HTTP_Router_Reply
public import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Courier {
    public struct Messages: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Courier {
    public var messages: Ory.Path.Admin.Courier.Messages { .init(contract: contract) }
}

extension Ory.Path.Admin.Courier.Messages {
    public func list(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        status: OryContracts1.Admin.Courier.Messages.Request.ListQuery.Status? = nil,
        recipient: String? = nil
    ) async throws(Ory.Failure) -> [Ory.Message] {
        try await self.contract.admin.courier.messages.list(OryContracts1.Admin.Courier.Messages.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, status: status, recipient: recipient)).body
    }

    public func listReply(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        status: OryContracts1.Admin.Courier.Messages.Request.ListQuery.Status? = nil,
        recipient: String? = nil
    ) async throws(Ory.Failure) -> HTTP.Reply.Message<OryContracts1.Admin.Courier.Messages.Reply.ListHeaders, [Ory.Message]> {
        try await self.contract.admin.courier.messages.list(OryContracts1.Admin.Courier.Messages.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, status: status, recipient: recipient))
    }
}
