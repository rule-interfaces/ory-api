public import Ory_Types

extension Ory.Path.Admin.Oauth2.Auth {
    public struct Requests: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Oauth2.Auth {
    public var requests: Ory.Path.Admin.Oauth2.Auth.Requests { .init(contract: contract) }
}
