public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Ory_Types

extension OryContracts1.Admin.Oauth2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func delete(_ query: OryContracts1.Admin.Oauth2.Tokens.Request.DeleteQuery) async throws(Ory.Failure)
        }
    }
}

extension OryContracts1.Admin.Oauth2.Tokens: HTTP.Interface {}

extension OryContracts1.Admin.Oauth2.Tokens.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/oauth2/tokens"
        HTTP.Query.form(OryContracts1.Admin.Oauth2.Tokens.Request.DeleteQuery.self)
    }
}

extension OryContracts1.Admin.Oauth2.Tokens {
    public enum Request {}
}

extension OryContracts1.Admin.Oauth2.Tokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var clientId: String

        public init(clientId: String) {
            self.clientId = clientId
        }
    }
}
