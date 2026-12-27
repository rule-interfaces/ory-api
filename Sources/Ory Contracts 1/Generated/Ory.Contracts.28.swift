public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Ory_Types

extension OryContracts1.Admin.Oauth2.Auth.Requests.Logout {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reject: Reject.Interface, Sendable {
        public protocol Interface {
            func replace(_ query: OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Reject.Request.ReplaceQuery) async throws(Ory.Failure)
        }
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Reject: HTTP.Interface {}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Reject.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/oauth2/auth/requests/logout/reject"
        HTTP.Query.form(OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Reject.Request.ReplaceQuery.self)
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Reject {
    public enum Request {}
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Reject.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var logoutChallenge: String

        public init(logoutChallenge: String) {
            self.logoutChallenge = logoutChallenge
        }
    }
}
