public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSettingsFlowWithLookupMethod: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var csrfToken: String?
        public var lookupSecretConfirm: Bool?
        public var lookupSecretDisable: Bool?
        public var lookupSecretRegenerate: Bool?
        public var lookupSecretReveal: Bool?
        public var transientPayload: JSON?

        public init(
            method: String,
            csrfToken: String? = nil,
            lookupSecretConfirm: Bool? = nil,
            lookupSecretDisable: Bool? = nil,
            lookupSecretRegenerate: Bool? = nil,
            lookupSecretReveal: Bool? = nil,
            transientPayload: JSON? = nil
        ) {
            self.method = method
            self.csrfToken = csrfToken
            self.lookupSecretConfirm = lookupSecretConfirm
            self.lookupSecretDisable = lookupSecretDisable
            self.lookupSecretRegenerate = lookupSecretRegenerate
            self.lookupSecretReveal = lookupSecretReveal
            self.transientPayload = transientPayload
        }
    }
}
