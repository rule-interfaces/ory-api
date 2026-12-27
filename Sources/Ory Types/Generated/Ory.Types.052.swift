public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectServices: Hashable, Sendable, JSON.Coded {
        public var accountExperience: Ory.ProjectServiceAccountExperience?
        public var identity: Ory.ProjectServiceIdentity?
        public var oauth2: Ory.ProjectServiceOAuth2?
        public var permission: Ory.ProjectServicePermission?
        public var talos: Ory.ProjectServiceTalos?

        public init(
            accountExperience: Ory.ProjectServiceAccountExperience? = nil,
            identity: Ory.ProjectServiceIdentity? = nil,
            oauth2: Ory.ProjectServiceOAuth2? = nil,
            permission: Ory.ProjectServicePermission? = nil,
            talos: Ory.ProjectServiceTalos? = nil
        ) {
            self.accountExperience = accountExperience
            self.identity = identity
            self.oauth2 = oauth2
            self.permission = permission
            self.talos = talos
        }
    }
}
