public import Ory_Types

extension Ory.Path.Oauth2 {
    public struct Sessions: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Oauth2 {
    public var sessions: Ory.Path.Oauth2.Sessions { .init(contract: contract) }
}
