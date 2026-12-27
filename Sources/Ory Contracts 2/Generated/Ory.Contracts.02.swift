public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Ory_Types

extension OryContracts2.Projects.Opl {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func create(projectId: String, _ request: String) async throws(Ory.Failure) -> Ory.OplValidateResult
        }
    }
}

extension OryContracts2.Projects.Opl.Validate: HTTP.Interface {}

extension OryContracts2.Projects.Opl.Validate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "projects"
        \.projectId
        "opl/validate"
        HTTP.Body.Coded(HTTP.Body.Text())
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}
