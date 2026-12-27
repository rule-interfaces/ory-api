public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Ory_Types

extension OryContracts1.Admin.Oauth2.Auth.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Login: Login.Interface, Sendable {
        public protocol Interface {
            func delete(_ query: OryContracts1.Admin.Oauth2.Auth.Sessions.Login.Request.DeleteQuery) async throws(Ory.Failure)
        }
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Sessions.Login: HTTP.Interface {}

extension OryContracts1.Admin.Oauth2.Auth.Sessions.Login.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/oauth2/auth/sessions/login"
        HTTP.Query.form(OryContracts1.Admin.Oauth2.Auth.Sessions.Login.Request.DeleteQuery.self)
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Sessions.Login {
    public enum Request {}
}

extension OryContracts1.Admin.Oauth2.Auth.Sessions.Login.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var subject: String?
        public var sid: String?

        public init(subject: String? = nil, sid: String? = nil) {
            self.subject = subject
            self.sid = sid
        }
    }
}
