import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Ory_Types

extension OryContracts2.SelfService.Login {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Test: Test.Interface, Sendable {
        public protocol Interface {
            func delete(_ query: OryContracts2.SelfService.Login.Test.Request.DeleteQuery, _ headers: OryContracts2.SelfService.Login.Test.Request.DeleteHeaders) async throws(Ory.Failure)
        }
    }
}

extension OryContracts2.SelfService.Login.Test: HTTP.Interface {}

extension OryContracts2.SelfService.Login.Test.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "self-service/login/test"
        HTTP.Query.form(OryContracts2.SelfService.Login.Test.Request.DeleteQuery.self)
        HTTP.Header.record(OryContracts2.SelfService.Login.Test.Request.DeleteHeaders.self)
    }
}

extension OryContracts2.SelfService.Login.Test {
    public enum Request {}
}

extension OryContracts2.SelfService.Login.Test.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension OryContracts2.SelfService.Login.Test.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var cookie: String?

        public init(cookie: String? = nil) {
            self.cookie = cookie
        }
    }
}

extension OryContracts2.SelfService.Login.Test.Request.DeleteHeaders {
    public static var names: [String] { ["Cookie"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cookie: values.cookie)
    }

    public var values: Values { .init(cookie: cookie) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts2.SelfService.Login.Test.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Cookie")
        public var cookie: String?

        public init(cookie: String? = nil) {
            self.cookie = cookie
        }
    }
}
