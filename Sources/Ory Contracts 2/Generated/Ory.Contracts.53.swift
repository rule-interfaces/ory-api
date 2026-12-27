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

extension OryContracts2.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TokenExchange: TokenExchange.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OryContracts2.Sessions.TokenExchange.Request.GetQuery) async throws(Ory.Failure) -> Ory.SuccessfulNativeLogin
        }
    }
}

extension OryContracts2.Sessions.TokenExchange: HTTP.Interface {}

extension OryContracts2.Sessions.TokenExchange.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "sessions/token-exchange"
        HTTP.Query.form(OryContracts2.Sessions.TokenExchange.Request.GetQuery.self)
    }
}

extension OryContracts2.Sessions.TokenExchange {
    public enum Request {}
}

extension OryContracts2.Sessions.TokenExchange.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var initCode: String
        public var returnToCode: String

        public init(initCode: String, returnToCode: String) {
            self.initCode = initCode
            self.returnToCode = returnToCode
        }
    }
}
