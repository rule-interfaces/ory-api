public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ory_Types

extension OryContracts2.SelfService.FedCm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func update(_ request: OryContracts2.SelfService.FedCm.Token.Request.Update) async throws(Ory.Failure) -> Ory.SuccessfulNativeLogin
        }
    }
}

extension OryContracts2.SelfService.FedCm.Token: HTTP.Interface {}

extension OryContracts2.SelfService.FedCm.Token.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "self-service/fed-cm/token"
        HTTP.Body.json(OryContracts2.SelfService.FedCm.Token.Request.Update.self)
    }
}

extension OryContracts2.SelfService.FedCm.Token {
    public enum Request {}
}

extension OryContracts2.SelfService.FedCm.Token.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var csrfToken: String
        public var token: String
        public var nonce: String?
        public var transientPayload: JSON?

        public init(csrfToken: String, token: String, nonce: String? = nil, transientPayload: JSON? = nil) {
            self.csrfToken = csrfToken
            self.token = token
            self.nonce = nonce
            self.transientPayload = transientPayload
        }
    }
}
