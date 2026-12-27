public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Ory_Types

extension OryContracts3.Workspaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            func list(workspace: String) async throws(Ory.Failure) -> Ory.ListWorkspaceProjects
        }
    }
}

extension OryContracts3.Workspaces.Projects: HTTP.Interface {}

extension OryContracts3.Workspaces.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "workspaces"
        \.workspace
        "projects"
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}
