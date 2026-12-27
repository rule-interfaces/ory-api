public import Ory_Types

extension Ory.Path.Admin.Oauth2 {
    public struct Auth: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Oauth2 {
    public var auth: Ory.Path.Admin.Oauth2.Auth { .init(contract: contract) }
}
