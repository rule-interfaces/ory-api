public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ory_Types

extension OryContracts1.Admin.Clients.Secrets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rotate: Rotate.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ query: OryContracts1.Admin.Clients.Secrets.Rotate.Request.CreateQuery,
                _ request: OryContracts1.Admin.Clients.Secrets.Rotate.Request.Create
            ) async throws(Ory.Failure) -> Ory.OAuth2Client
            func delete(id: String, _ query: OryContracts1.Admin.Clients.Secrets.Rotate.Request.DeleteQuery) async throws(Ory.Failure) -> Ory.OAuth2Client
        }
    }
}

extension OryContracts1.Admin.Clients.Secrets.Rotate: HTTP.Interface {}

extension OryContracts1.Admin.Clients.Secrets.Rotate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/clients"
        \.id
        "secrets/rotate"
        HTTP.Query.form(OryContracts1.Admin.Clients.Secrets.Rotate.Request.CreateQuery.self)
        HTTP.Body.json(OryContracts1.Admin.Clients.Secrets.Rotate.Request.Create.self)
    }
}

extension OryContracts1.Admin.Clients.Secrets.Rotate.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/clients"
        \.id
        "secrets/rotate"
        HTTP.Query.form(OryContracts1.Admin.Clients.Secrets.Rotate.Request.DeleteQuery.self)
    }
}

extension OryContracts1.Admin.Clients.Secrets.Rotate {
    public enum Request {}
}

extension OryContracts1.Admin.Clients.Secrets.Rotate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var clientId: String?

        public init(clientId: String? = nil) {
            self.clientId = clientId
        }
    }
}

extension OryContracts1.Admin.Clients.Secrets.Rotate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var clientSecret: String?

        public init(clientSecret: String? = nil) {
            self.clientSecret = clientSecret
        }
    }
}

extension OryContracts1.Admin.Clients.Secrets.Rotate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var clientId: String?

        public init(clientId: String? = nil) {
            self.clientId = clientId
        }
    }
}
