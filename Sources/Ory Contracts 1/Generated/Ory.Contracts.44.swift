public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ory_Types

extension OryContracts1.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TestLoginFlows: TestLoginFlows.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OryContracts1.Admin.TestLoginFlows.Request.Create) async throws(Ory.Failure) -> Ory.LoginFlow
        }
    }
}

extension OryContracts1.Admin.TestLoginFlows: HTTP.Interface {}

extension OryContracts1.Admin.TestLoginFlows.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/test-login-flows"
        HTTP.Body.json(OryContracts1.Admin.TestLoginFlows.Request.Create.self)
    }
}

extension OryContracts1.Admin.TestLoginFlows {
    public enum Request {}
}

extension OryContracts1.Admin.TestLoginFlows.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var providerId: String

        public init(providerId: String) {
            self.providerId = providerId
        }
    }
}
