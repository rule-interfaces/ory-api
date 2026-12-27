import Coder_Macros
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

extension OryContracts2.RelationTuples {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Expand: Expand.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OryContracts2.RelationTuples.Expand.Request.GetQuery) async throws(Ory.Failure) -> Ory.ExpandedPermissionTree
        }
    }
}

extension OryContracts2.RelationTuples.Expand: HTTP.Interface {}

extension OryContracts2.RelationTuples.Expand.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "relation-tuples/expand"
        HTTP.Query.form(OryContracts2.RelationTuples.Expand.Request.GetQuery.self)
    }
}

extension OryContracts2.RelationTuples.Expand {
    public enum Request {}
}

extension OryContracts2.RelationTuples.Expand.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var namespace: String
        public var object: String
        public var relation: String
        @Named("max-depth")
        public var maxDepth: Int64?

        public init(namespace: String, object: String, relation: String, maxDepth: Int64? = nil) {
            self.namespace = namespace
            self.object = object
            self.relation = relation
            self.maxDepth = maxDepth
        }
    }
}
