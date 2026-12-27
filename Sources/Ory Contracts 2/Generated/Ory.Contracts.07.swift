public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Ory_Types

extension OryContracts2.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String) async throws(Ory.Failure) -> [Ory.ProjectMember]
            func delete(projectId: String, member: String) async throws(Ory.Failure)
        }
    }
}

extension OryContracts2.Projects.Members: HTTP.Interface {}

extension OryContracts2.Projects.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "projects"
        \.projectId
        "members"
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts2.Projects.Members.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "projects"
        \.projectId
        "members"
        \.member
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}
