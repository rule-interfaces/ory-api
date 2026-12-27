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

extension OryContracts1.Admin.Oauth2.Auth.Requests.Device {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accept: Accept.Interface, Sendable {
        public protocol Interface {
            func replace(
                _ query: OryContracts1.Admin.Oauth2.Auth.Requests.Device.Accept.Request.ReplaceQuery,
                _ request: OryContracts1.Admin.Oauth2.Auth.Requests.Device.Accept.Request.Replace
            ) async throws(Ory.Failure) -> Ory.OAuth2RedirectTo
        }
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Device.Accept: HTTP.Interface {}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Device.Accept.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/oauth2/auth/requests/device/accept"
        HTTP.Query.form(OryContracts1.Admin.Oauth2.Auth.Requests.Device.Accept.Request.ReplaceQuery.self)
        HTTP.Body.json(OryContracts1.Admin.Oauth2.Auth.Requests.Device.Accept.Request.Replace.self)
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Device.Accept {
    public enum Request {}
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Device.Accept.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var deviceChallenge: String

        public init(deviceChallenge: String) {
            self.deviceChallenge = deviceChallenge
        }
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Device.Accept.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var userCode: String?

        public init(userCode: String? = nil) {
            self.userCode = userCode
        }
    }
}
