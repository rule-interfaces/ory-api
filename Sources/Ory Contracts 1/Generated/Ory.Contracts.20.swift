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

extension OryContracts1.Admin.Oauth2.Auth.Requests.Consent {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reject: Reject.Interface, Sendable {
        public protocol Interface {
            func replace(
                _ query: OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Reject.Request.ReplaceQuery,
                _ request: OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Reject.Request.Replace
            ) async throws(Ory.Failure) -> Ory.OAuth2RedirectTo
        }
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Reject: HTTP.Interface {}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Reject.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/oauth2/auth/requests/consent/reject"
        HTTP.Query.form(OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Reject.Request.ReplaceQuery.self)
        HTTP.Body.json(OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Reject.Request.Replace.self)
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Reject {
    public enum Request {}
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Reject.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var consentChallenge: String

        public init(consentChallenge: String) {
            self.consentChallenge = consentChallenge
        }
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Reject.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var error: String?
        public var errorDebug: String?
        public var errorDescription: String?
        public var errorHint: String?
        public var statusCode: Int64?

        public init(error: String? = nil, errorDebug: String? = nil, errorDescription: String? = nil, errorHint: String? = nil, statusCode: Int64? = nil) {
            self.error = error
            self.errorDebug = errorDebug
            self.errorDescription = errorDescription
            self.errorHint = errorHint
            self.statusCode = statusCode
        }
    }
}
