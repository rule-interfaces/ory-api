public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Provider: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var configUrl: String?
        public var domainHint: String?
        public var fields: [String]?
        public var loginHint: String?
        public var nonce: String?
        public var parameters: [String: String]?

        public init(
            clientId: String? = nil,
            configUrl: String? = nil,
            domainHint: String? = nil,
            fields: [String]? = nil,
            loginHint: String? = nil,
            nonce: String? = nil,
            parameters: [String: String]? = nil
        ) {
            self.clientId = clientId
            self.configUrl = configUrl
            self.domainHint = domainHint
            self.fields = fields
            self.loginHint = loginHint
            self.nonce = nonce
            self.parameters = parameters
        }
    }
}
