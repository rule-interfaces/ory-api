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

extension OryContracts2.SelfService {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Errors: Errors.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OryContracts2.SelfService.Errors.Request.GetQuery) async throws(Ory.Failure) -> Ory.FlowError
        }
    }
}

extension OryContracts2.SelfService.Errors: HTTP.Interface {}

extension OryContracts2.SelfService.Errors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "self-service/errors"
        HTTP.Query.form(OryContracts2.SelfService.Errors.Request.GetQuery.self)
    }
}

extension OryContracts2.SelfService.Errors {
    public enum Request {}
}

extension OryContracts2.SelfService.Errors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
