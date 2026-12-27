public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Workspace: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var accessPolicy: Ory.Workspace.AccessPolicy?
        public var organizationId: String?
        public var subscriptionId: String?
        public var subscriptionPlan: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            accessPolicy: Ory.Workspace.AccessPolicy? = nil,
            organizationId: String? = nil,
            subscriptionId: String? = nil,
            subscriptionPlan: String? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
            self.accessPolicy = accessPolicy
            self.organizationId = organizationId
            self.subscriptionId = subscriptionId
            self.subscriptionPlan = subscriptionPlan
        }
    }
}

extension Ory.Workspace.AccessPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHECK_ORGANIZATION_AND_WORKSPACE_MEMBERSHIP": .checkOrganizationAndWorkspaceMembership
            case "CHECK_ACCESS_PERMISSION": .checkAccessPermission
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checkOrganizationAndWorkspaceMembership: "CHECK_ORGANIZATION_AND_WORKSPACE_MEMBERSHIP"
        case .checkAccessPermission: "CHECK_ACCESS_PERMISSION"
        case .other(let value): value
        }
    }
}

extension Ory.Workspace {
    public enum AccessPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checkOrganizationAndWorkspaceMembership
        case checkAccessPermission
        case other(String)
    }
}
