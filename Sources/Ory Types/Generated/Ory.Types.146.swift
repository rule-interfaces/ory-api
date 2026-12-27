public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSettingsFlowWithOidcMethod: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var csrfToken: String?
        public var flow: String?
        public var link: String?
        public var traits: JSON?
        public var transientPayload: JSON?
        public var unlink: String?
        public var upstreamParameters: JSON?

        public init(
            method: String,
            csrfToken: String? = nil,
            flow: String? = nil,
            link: String? = nil,
            traits: JSON? = nil,
            transientPayload: JSON? = nil,
            unlink: String? = nil,
            upstreamParameters: JSON? = nil
        ) {
            self.method = method
            self.csrfToken = csrfToken
            self.flow = flow
            self.link = link
            self.traits = traits
            self.transientPayload = transientPayload
            self.unlink = unlink
            self.upstreamParameters = upstreamParameters
        }
    }
}
