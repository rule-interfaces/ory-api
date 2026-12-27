public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Ory_Types

extension OryContracts1.Admin.Identities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credentials: Credentials.Interface, Sendable {
        public protocol Interface {
            func delete(id: String, type: String, _ query: OryContracts1.Admin.Identities.Credentials.Request.DeleteQuery) async throws(Ory.Failure)
        }
    }
}

extension OryContracts1.Admin.Identities.Credentials: HTTP.Interface {}

extension OryContracts1.Admin.Identities.Credentials.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/identities"
        \.id
        "credentials"
        \.type
        HTTP.Query.form(OryContracts1.Admin.Identities.Credentials.Request.DeleteQuery.self)
    }
}

extension OryContracts1.Admin.Identities.Credentials {
    public enum Request {}
}

extension OryContracts1.Admin.Identities.Credentials.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var identifier: String?

        public init(identifier: String? = nil) {
            self.identifier = identifier
        }
    }
}
