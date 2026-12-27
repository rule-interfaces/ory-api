public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.Projects.Item {
    public struct EventStream: Sendable {
        package let contract: OryContracts.API
        package let projectId: String
        package let eventStreamId: String
    }
}

extension Ory.Path.Projects.Item {
    public func eventStream(_ eventStreamId: String) -> Ory.Path.Projects.Item.EventStream { .init(contract: contract, projectId: projectId, eventStreamId: eventStreamId) }
}

extension Ory.Path.Projects.Item.EventStream {
    public func replace(
        eventTypes: [String]? = nil,
        httpsAuthHeaderName: String? = nil,
        httpsAuthSecret: String? = nil,
        httpsAuthType: OryContracts2.Projects.Eventstreams.Request.Replace.HttpsAuthType? = nil,
        httpsEndpoint: String? = nil,
        includeSecurityContext: Bool? = nil,
        roleArn: String? = nil,
        status: OryContracts2.Projects.Eventstreams.Request.Replace.Status? = nil,
        topicArn: String? = nil,
        type: OryContracts2.Projects.Eventstreams.Request.Replace.TypeValue? = nil
    ) async throws(Ory.Failure) -> Ory.EventStream {
        try await self.contract.projects.eventstreams.replace(
            projectId: self.projectId,
            eventStreamId: self.eventStreamId,
            OryContracts2.Projects.Eventstreams.Request.Replace(
                eventTypes: eventTypes,
                httpsAuthHeaderName: httpsAuthHeaderName,
                httpsAuthSecret: httpsAuthSecret,
                httpsAuthType: httpsAuthType,
                httpsEndpoint: httpsEndpoint,
                includeSecurityContext: includeSecurityContext,
                roleArn: roleArn,
                status: status,
                topicArn: topicArn,
                type: type
            )
        )
    }

    public func delete() async throws(Ory.Failure) { try await self.contract.projects.eventstreams.delete(projectId: self.projectId, eventStreamId: self.eventStreamId) }
}
