public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuccessfulProjectUpdate: Hashable, Sendable, JSON.Coded {
        public var project: Ory.Project
        public var warnings: [Ory.Warning]

        public init(project: Ory.Project, warnings: [Ory.Warning]) {
            self.project = project
            self.warnings = warnings
        }
    }
}
