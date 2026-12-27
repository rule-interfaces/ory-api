public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Ory_Types

extension OryContracts1.Oauth2.Device {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Auth: Auth.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OryContracts1.Oauth2.Device.Auth.Request.Create) async throws(Ory.Failure) -> Ory.DeviceAuthorization
        }
    }
}

extension OryContracts1.Oauth2.Device.Auth: HTTP.Interface {}

extension OryContracts1.Oauth2.Device.Auth.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "oauth2/device/auth"
        HTTP.Body.form(OryContracts1.Oauth2.Device.Auth.Request.Create.self)
    }
}

extension OryContracts1.Oauth2.Device.Auth {
    public enum Request {}
}

extension OryContracts1.Oauth2.Device.Auth.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var clientId: String
        public var audience: String?
        public var clientAssertion: String?
        public var clientAssertionType: String?
        public var clientSecret: String?
        public var resource: [String]?
        public var scope: String?

        public init(
            clientId: String,
            audience: String? = nil,
            clientAssertion: String? = nil,
            clientAssertionType: String? = nil,
            clientSecret: String? = nil,
            resource: [String]? = nil,
            scope: String? = nil
        ) {
            self.clientId = clientId
            self.audience = audience
            self.clientAssertion = clientAssertion
            self.clientAssertionType = clientAssertionType
            self.clientSecret = clientSecret
            self.resource = resource
            self.scope = scope
        }
    }
}
