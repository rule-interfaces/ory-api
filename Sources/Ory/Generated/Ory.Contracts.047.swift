public import Coder
public import IETF_RFC_9562
import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Recovery {
    public struct Code: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Recovery {
    public var code: Ory.Path.Admin.Recovery.Code { .init(contract: contract) }
}

extension Ory.Path.Admin.Recovery.Code {
    public func create(identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, expiresIn: String? = nil, flowType: String? = nil) async throws(Ory.Failure) -> Ory.RecoveryCodeForIdentity {
        try await self.contract.admin.recovery.code.create(OryContracts1.Admin.Recovery.Code.Request.Create(identityId: identityId, expiresIn: expiresIn, flowType: flowType))
    }
}
