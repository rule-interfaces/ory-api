public import Coder
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Ory_Types

extension OryContracts3.Workspaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func list(workspace: String) async throws(Ory.Failure) -> [Ory.WorkspaceApiKey]
            func create(workspace: String, _ request: OryContracts3.Workspaces.Tokens.Request.Create) async throws(Ory.Failure) -> Ory.WorkspaceApiKey
            func delete(workspace: String, tokenId: String) async throws(Ory.Failure)
        }
    }
}

extension OryContracts3.Workspaces.Tokens: HTTP.Interface {}

extension OryContracts3.Workspaces.Tokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "workspaces"
        \.workspace
        "tokens"
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts3.Workspaces.Tokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "workspaces"
        \.workspace
        "tokens"
        HTTP.Body.json(OryContracts3.Workspaces.Tokens.Request.Create.self)
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts3.Workspaces.Tokens.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "workspaces"
        \.workspace
        "tokens"
        \.tokenId
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts3.Workspaces.Tokens {
    public enum Request {}
}

extension OryContracts3.Workspaces.Tokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(name: String, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.name = name
            self.expiresAt = expiresAt
        }
    }
}
