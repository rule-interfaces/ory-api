public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ory_Types

extension OryContracts2.SelfService.Logout {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Api: Api.Interface, Sendable {
        public protocol Interface {
            func delete(_ request: OryContracts2.SelfService.Logout.Api.Request.Delete) async throws(Ory.Failure)
        }
    }
}

extension OryContracts2.SelfService.Logout.Api: HTTP.Interface {}

extension OryContracts2.SelfService.Logout.Api.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "self-service/logout/api"
        HTTP.Body.json(OryContracts2.SelfService.Logout.Api.Request.Delete.self)
    }
}

extension OryContracts2.SelfService.Logout.Api {
    public enum Request {}
}

extension OryContracts2.SelfService.Logout.Api.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var sessionToken: String

        public init(sessionToken: String) {
            self.sessionToken = sessionToken
        }
    }
}
