public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWorkspaces: Hashable, Sendable, JSON.Coded {
        public var hasNextPage: Bool
        public var nextPageToken: String
        public var workspaces: [Ory.Workspace]

        public init(hasNextPage: Bool, nextPageToken: String, workspaces: [Ory.Workspace]) {
            self.hasNextPage = hasNextPage
            self.nextPageToken = nextPageToken
            self.workspaces = workspaces
        }
    }
}
