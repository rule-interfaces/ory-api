import Coder_Macros
public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerifiableCredentialResponse: Hashable, Sendable, JSON.Coded {
        @Named("credential_draft_00")
        public var credentialDraft00: String?
        public var format: String?

        public init(credentialDraft00: String? = nil, format: String? = nil) {
            self.credentialDraft00 = credentialDraft00
            self.format = format
        }
    }
}
