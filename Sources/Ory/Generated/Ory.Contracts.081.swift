public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.Projects.Item {
    public struct Eventstreams: Sendable {
        package let contract: OryContracts.API
        package let projectId: String
    }
}

extension Ory.Path.Projects.Item {
    public var eventstreams: Ory.Path.Projects.Item.Eventstreams { .init(contract: contract, projectId: projectId) }
}

extension Ory.Path.Projects.Item.Eventstreams {
    public func list() async throws(Ory.Failure) -> Ory.ListEventStreams { try await self.contract.projects.eventstreams.list(projectId: self.projectId) }

    public func create(
        type: OryContracts2.Projects.Eventstreams.Request.Create.TypeValue,
        eventTypes: [String]? = nil,
        httpsAuthHeaderName: String? = nil,
        httpsAuthSecret: String? = nil,
        httpsAuthType: OryContracts2.Projects.Eventstreams.Request.Create.HttpsAuthType? = nil,
        httpsEndpoint: String? = nil,
        includeSecurityContext: Bool? = nil,
        roleArn: String? = nil,
        status: OryContracts2.Projects.Eventstreams.Request.Create.Status? = nil,
        topicArn: String? = nil
    ) async throws(Ory.Failure) -> Ory.EventStream {
        try await self.contract.projects.eventstreams.create(
            projectId: self.projectId,
            OryContracts2.Projects.Eventstreams.Request.Create(
                type: type,
                eventTypes: eventTypes,
                httpsAuthHeaderName: httpsAuthHeaderName,
                httpsAuthSecret: httpsAuthSecret,
                httpsAuthType: httpsAuthType,
                httpsEndpoint: httpsEndpoint,
                includeSecurityContext: includeSecurityContext,
                roleArn: roleArn,
                status: status,
                topicArn: topicArn
            )
        )
    }
}
