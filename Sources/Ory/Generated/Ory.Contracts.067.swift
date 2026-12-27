public import Ory_Types

extension Ory.Path.Oauth2 {
    public struct Device: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Oauth2 {
    public var device: Ory.Path.Oauth2.Device { .init(contract: contract) }
}
