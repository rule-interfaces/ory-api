public import Ory_Types

extension Ory.Path.Admin.Oauth2.Auth.Requests {
    public struct Device: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests {
    public var device: Ory.Path.Admin.Oauth2.Auth.Requests.Device { .init(contract: contract) }
}
