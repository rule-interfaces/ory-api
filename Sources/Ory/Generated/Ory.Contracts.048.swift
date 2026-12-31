public import Coder
public import IETF_RFC_9562
import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Recovery {
    public struct Link: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Recovery {
    public var link: Ory.Path.Admin.Recovery.Link { .init(contract: contract) }
}

extension Ory.Path.Admin.Recovery.Link {
    public func create(identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, returnTo: String? = nil, expiresIn: String? = nil) async throws(Ory.Failure) -> Ory.RecoveryLinkForIdentity {
        try await self.contract.admin.recovery.link.create(
            OryContracts1.Admin.Recovery.Link.Request.CreateQuery(returnTo: returnTo),
            OryContracts1.Admin.Recovery.Link.Request.Create(identityId: identityId, expiresIn: expiresIn)
        )
    }
}
