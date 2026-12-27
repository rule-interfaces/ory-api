public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CredentialSupportedDraft00: Hashable, Sendable, JSON.Coded {
        public var cryptographicBindingMethodsSupported: [String]?
        public var cryptographicSuitesSupported: [String]?
        public var format: String?
        public var types: [String]?

        public init(cryptographicBindingMethodsSupported: [String]? = nil, cryptographicSuitesSupported: [String]? = nil, format: String? = nil, types: [String]? = nil) {
            self.cryptographicBindingMethodsSupported = cryptographicBindingMethodsSupported
            self.cryptographicSuitesSupported = cryptographicSuitesSupported
            self.format = format
            self.types = types
        }
    }
}
