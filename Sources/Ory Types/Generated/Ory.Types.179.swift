public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityCredentialsWebAuthn: Hashable, Sendable, JSON.Coded {
        public var addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var attestation: Ory.IdentityCredentialsWebAuthnAttestation?
        public var attestationType: String?
        public var authenticator: Ory.IdentityCredentialsWebAuthnAuthenticator?
        public var displayName: String?
        public var flags: Ory.IdentityCredentialsWebAuthnFlags?
        public var id: [Int64]?
        public var isPasswordless: Bool?
        public var publicKey: [Int64]?
        public var transport: [String]?

        public init(
            addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            attestation: Ory.IdentityCredentialsWebAuthnAttestation? = nil,
            attestationType: String? = nil,
            authenticator: Ory.IdentityCredentialsWebAuthnAuthenticator? = nil,
            displayName: String? = nil,
            flags: Ory.IdentityCredentialsWebAuthnFlags? = nil,
            id: [Int64]? = nil,
            isPasswordless: Bool? = nil,
            publicKey: [Int64]? = nil,
            transport: [String]? = nil
        ) {
            self.addedAt = addedAt
            self.attestation = attestation
            self.attestationType = attestationType
            self.authenticator = authenticator
            self.displayName = displayName
            self.flags = flags
            self.id = id
            self.isPasswordless = isPasswordless
            self.publicKey = publicKey
            self.transport = transport
        }
    }
}
