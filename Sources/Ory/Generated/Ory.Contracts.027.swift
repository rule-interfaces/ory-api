public import Ory_Types

extension Ory.Path.Admin {
    public struct Oauth2: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin {
    public var oauth2: Ory.Path.Admin.Oauth2 { .init(contract: contract) }
}
