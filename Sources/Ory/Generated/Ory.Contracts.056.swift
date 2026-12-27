public import Ory_Types

extension Ory.Path.Admin.Trust.Grants {
    public struct JwtBearer: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Trust.Grants {
    public var jwtBearer: Ory.Path.Admin.Trust.Grants.JwtBearer { .init(contract: contract) }
}
