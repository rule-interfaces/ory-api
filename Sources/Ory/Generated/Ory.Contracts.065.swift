public import Ory_Types

extension Ory.Path {
    public struct Oauth2: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path {
    public var oauth2: Ory.Path.Oauth2 { .init(contract: contract) }
}
