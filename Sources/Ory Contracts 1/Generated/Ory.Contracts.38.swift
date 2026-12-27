public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Ory_Types

extension OryContracts1.Admin.Recovery {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Code: Code.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OryContracts1.Admin.Recovery.Code.Request.Create) async throws(Ory.Failure) -> Ory.RecoveryCodeForIdentity
        }
    }
}

extension OryContracts1.Admin.Recovery.Code: HTTP.Interface {}

extension OryContracts1.Admin.Recovery.Code.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/recovery/code"
        HTTP.Body.json(OryContracts1.Admin.Recovery.Code.Request.Create.self)
    }
}

extension OryContracts1.Admin.Recovery.Code {
    public enum Request {}
}

extension OryContracts1.Admin.Recovery.Code.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var expiresIn: String?
        public var flowType: String?

        public init(identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, expiresIn: String? = nil, flowType: String? = nil) {
            self.identityId = identityId
            self.expiresIn = expiresIn
            self.flowType = flowType
        }
    }
}
