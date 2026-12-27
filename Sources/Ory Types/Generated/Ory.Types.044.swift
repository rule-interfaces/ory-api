public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOrganizationResponse: Hashable, Sendable, JSON.Coded {
        public var organization: Ory.Organization

        public init(organization: Ory.Organization) {
            self.organization = organization
        }
    }
}
