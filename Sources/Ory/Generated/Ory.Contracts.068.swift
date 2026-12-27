import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Oauth2.Device {
    public struct Auth: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Oauth2.Device {
    public var auth: Ory.Path.Oauth2.Device.Auth { .init(contract: contract) }
}

extension Ory.Path.Oauth2.Device.Auth {
    public func create(
        clientId: String,
        audience: String? = nil,
        clientAssertion: String? = nil,
        clientAssertionType: String? = nil,
        clientSecret: String? = nil,
        resource: [String]? = nil,
        scope: String? = nil
    ) async throws(Ory.Failure) -> Ory.DeviceAuthorization {
        try await self.contract.oauth2.device.auth.create(
            OryContracts1.Oauth2.Device.Auth.Request.Create(
                clientId: clientId,
                audience: audience,
                clientAssertion: clientAssertion,
                clientAssertionType: clientAssertionType,
                clientSecret: clientSecret,
                resource: resource,
                scope: scope
            )
        )
    }
}
