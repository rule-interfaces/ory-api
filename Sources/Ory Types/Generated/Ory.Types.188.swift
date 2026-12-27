public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContinueWithDeviceAuthnPinEntryUiData: Hashable, Sendable, JSON.Coded {
        public var ciphertext: String
        public var enc: String

        public init(ciphertext: String, enc: String) {
            self.ciphertext = ciphertext
            self.enc = enc
        }
    }
}
