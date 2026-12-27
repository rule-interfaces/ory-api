public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOrganizationsResponse: Hashable, Sendable, JSON.Coded {
        public var hasNextPage: Bool
        public var nextPageToken: String
        public var organizations: [Ory.Organization]

        public init(hasNextPage: Bool, nextPageToken: String, organizations: [Ory.Organization]) {
            self.hasNextPage = hasNextPage
            self.nextPageToken = nextPageToken
            self.organizations = organizations
        }
    }
}
