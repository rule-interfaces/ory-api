import Ory_Contracts_2
public import Ory_Types

extension Ory.Path {
    public struct Userinfo: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path {
    public var userinfo: Ory.Path.Userinfo { .init(contract: contract) }
}

extension Ory.Path.Userinfo {
    public func get(dpoP: String? = nil) async throws(Ory.Failure) -> Ory.OidcUserInfo { try await self.contract.userinfo.get(OryContracts2.Userinfo.Request.GetHeaders(dpoP: dpoP)) }
}
