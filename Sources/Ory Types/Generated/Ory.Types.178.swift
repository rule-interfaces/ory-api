public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityWithCredentialsOidcConfigProvider: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var subject: String
        public var organization: String?
        public var useAutoLink: Bool?

        public init(provider: String, subject: String, organization: String? = nil, useAutoLink: Bool? = nil) {
            self.provider = provider
            self.subject = subject
            self.organization = organization
            self.useAutoLink = useAutoLink
        }
    }
}
