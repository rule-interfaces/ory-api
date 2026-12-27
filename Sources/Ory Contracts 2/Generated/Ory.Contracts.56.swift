import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Ory_Types

extension OryContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Userinfo: Userinfo.Interface, Sendable {
        public protocol Interface {
            func get(_ headers: OryContracts2.Userinfo.Request.GetHeaders) async throws(Ory.Failure) -> Ory.OidcUserInfo
        }
    }
}

extension OryContracts2.Userinfo: HTTP.Interface {}

extension OryContracts2.Userinfo.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "userinfo"
        HTTP.Header.record(OryContracts2.Userinfo.Request.GetHeaders.self)
    }
}

extension OryContracts2.Userinfo {
    public enum Request {}
}

extension OryContracts2.Userinfo.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var dpoP: String?

        public init(dpoP: String? = nil) {
            self.dpoP = dpoP
        }
    }
}

extension OryContracts2.Userinfo.Request.GetHeaders {
    public static var names: [String] { ["DPoP"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(dpoP: values.dpoP)
    }

    public var values: Values { .init(dpoP: dpoP) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts2.Userinfo.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("DPoP")
        public var dpoP: String?

        public init(dpoP: String? = nil) {
            self.dpoP = dpoP
        }
    }
}
