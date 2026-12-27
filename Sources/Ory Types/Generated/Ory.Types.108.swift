public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntrospectedOAuth2TokenConfirmation: Hashable, Sendable, JSON.Coded {
        public var jkt: String?

        public init(jkt: String? = nil) {
            self.jkt = jkt
        }
    }
}
