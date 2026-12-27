public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Ory_Types

extension OryContracts1.Opl.Syntax {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Check: Check.Interface, Sendable {
        public protocol Interface {
            func create(_ request: String) async throws(Ory.Failure) -> Ory.CheckOplSyntaxResult
        }
    }
}

extension OryContracts1.Opl.Syntax.Check: HTTP.Interface {}

extension OryContracts1.Opl.Syntax.Check.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "opl/syntax/check"
        HTTP.Body.Coded(HTTP.Body.Text())
    }
}
