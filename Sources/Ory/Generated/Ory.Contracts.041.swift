public import Ory_Types

extension Ory.Path.Admin.Oauth2.Auth {
    public struct Sessions: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Oauth2.Auth {
    public var sessions: Ory.Path.Admin.Oauth2.Auth.Sessions { .init(contract: contract) }
}
