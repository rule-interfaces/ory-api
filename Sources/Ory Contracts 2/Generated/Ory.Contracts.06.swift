public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Ory_Types

extension OryContracts2.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revision: Revision.Interface, Sendable {
        public protocol Interface {
            func update(projectId: String, revisionId: String, _ request: [Ory.JsonPatch]) async throws(Ory.Failure) -> Ory.SuccessfulProjectUpdate
        }
    }
}

extension OryContracts2.Projects.Revision: HTTP.Interface {}

extension OryContracts2.Projects.Revision.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "projects"
        \.projectId
        "revision"
        \.revisionId
        HTTP.Body.json([Ory.JsonPatch].self)
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}
