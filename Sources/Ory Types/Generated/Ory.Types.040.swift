public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationOnboardingPortalLinksResponse: Hashable, Sendable, JSON.Coded {
        public var links: [Ory.OnboardingPortalLink]

        public init(links: [Ory.OnboardingPortalLink]) {
            self.links = links
        }
    }
}
