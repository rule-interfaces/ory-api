public import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Oauth2.Auth.Requests.Device {
    public struct Accept: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests.Device {
    public var accept: Ory.Path.Admin.Oauth2.Auth.Requests.Device.Accept { .init(contract: contract) }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests.Device.Accept {
    public func replace(
        _ query: OryContracts1.Admin.Oauth2.Auth.Requests.Device.Accept.Request.ReplaceQuery,
        _ request: OryContracts1.Admin.Oauth2.Auth.Requests.Device.Accept.Request.Replace
    ) async throws(Ory.Failure) -> Ory.OAuth2RedirectTo {
        try await self.contract.admin.oauth2.auth.requests.device.accept.replace(query, request)
    }
}
