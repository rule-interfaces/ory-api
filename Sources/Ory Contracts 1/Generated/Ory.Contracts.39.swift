public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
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
    public struct Link: Link.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: OryContracts1.Admin.Recovery.Link.Request.CreateQuery,
                _ request: OryContracts1.Admin.Recovery.Link.Request.Create
            ) async throws(Ory.Failure) -> Ory.RecoveryLinkForIdentity
        }
    }
}

extension OryContracts1.Admin.Recovery.Link: HTTP.Interface {}

extension OryContracts1.Admin.Recovery.Link.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/recovery/link"
        HTTP.Query.form(OryContracts1.Admin.Recovery.Link.Request.CreateQuery.self)
        HTTP.Body.json(OryContracts1.Admin.Recovery.Link.Request.Create.self)
    }
}

extension OryContracts1.Admin.Recovery.Link {
    public enum Request {}
}

extension OryContracts1.Admin.Recovery.Link.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var returnTo: String?

        public init(returnTo: String? = nil) {
            self.returnTo = returnTo
        }
    }
}

extension OryContracts1.Admin.Recovery.Link.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var expiresIn: String?

        public init(identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, expiresIn: String? = nil) {
            self.identityId = identityId
            self.expiresIn = expiresIn
        }
    }
}
