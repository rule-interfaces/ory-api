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

extension OryContracts2.SelfService.Recovery {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Browser: Browser.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OryContracts2.SelfService.Recovery.Browser.Request.GetQuery) async throws(Ory.Failure) -> Ory.RecoveryFlow
        }
    }
}

extension OryContracts2.SelfService.Recovery.Browser: HTTP.Interface {}

extension OryContracts2.SelfService.Recovery.Browser.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "self-service/recovery/browser"
        HTTP.Query.form(OryContracts2.SelfService.Recovery.Browser.Request.GetQuery.self)
    }
}

extension OryContracts2.SelfService.Recovery.Browser {
    public enum Request {}
}

extension OryContracts2.SelfService.Recovery.Browser.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var returnTo: String?
        public var skipSettings: String?

        public init(returnTo: String? = nil, skipSettings: String? = nil) {
            self.returnTo = returnTo
            self.skipSettings = skipSettings
        }
    }
}
