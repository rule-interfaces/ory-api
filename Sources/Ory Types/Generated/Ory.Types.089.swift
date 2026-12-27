public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWorkspaceProjects: Hashable, Sendable, JSON.Coded {
        public var hasNextPage: Bool
        public var nextPage: String
        public var projects: [Ory.ProjectMetadata]

        public init(hasNextPage: Bool, nextPage: String, projects: [Ory.ProjectMetadata]) {
            self.hasNextPage = hasNextPage
            self.nextPage = nextPage
            self.projects = projects
        }
    }
}
