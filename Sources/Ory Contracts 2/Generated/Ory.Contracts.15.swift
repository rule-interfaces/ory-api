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

extension OryContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RelationTuples: RelationTuples.Interface, Sendable {
        public protocol Interface {
            var batch: OryContracts2.RelationTuples.Batch { get }
            var check: OryContracts2.RelationTuples.Check { get }
            var expand: OryContracts2.RelationTuples.Expand { get }
            func list(_ query: OryContracts2.RelationTuples.Request.ListQuery) async throws(Ory.Failure) -> Ory.Relationships
        }
    }
}

extension OryContracts2.RelationTuples: HTTP.Interface {}

extension OryContracts2.RelationTuples.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "relation-tuples"
        HTTP.Query.form(OryContracts2.RelationTuples.Request.ListQuery.self)
    }
}

extension OryContracts2.RelationTuples {
    public enum Request {}
}

extension OryContracts2.RelationTuples.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var pageToken: String?
        public var namespace: String?
        public var object: String?
        public var relation: String?
        public var subjectId: String?
        @Named("subject_set.namespace")
        public var subjectSetNamespace: String?
        @Named("subject_set.object")
        public var subjectSetObject: String?
        @Named("subject_set.relation")
        public var subjectSetRelation: String?

        public init(
            pageSize: Int64? = nil,
            pageToken: String? = nil,
            namespace: String? = nil,
            object: String? = nil,
            relation: String? = nil,
            subjectId: String? = nil,
            subjectSetNamespace: String? = nil,
            subjectSetObject: String? = nil,
            subjectSetRelation: String? = nil
        ) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.namespace = namespace
            self.object = object
            self.relation = relation
            self.subjectId = subjectId
            self.subjectSetNamespace = subjectSetNamespace
            self.subjectSetObject = subjectSetObject
            self.subjectSetRelation = subjectSetRelation
        }
    }
}
