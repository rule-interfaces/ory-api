import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ory_Types

extension OryContracts2.RelationTuples {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Check: Check.Interface, Sendable {
        public protocol Interface {
            var openapi: OryContracts2.RelationTuples.Check.Openapi { get }
            func get(_ query: OryContracts2.RelationTuples.Check.Request.GetQuery) async throws(Ory.Failure) -> Ory.CheckPermissionResult
            func create(
                _ query: OryContracts2.RelationTuples.Check.Request.CreateQuery,
                _ request: OryContracts2.RelationTuples.Check.Request.Create
            ) async throws(Ory.Failure) -> Ory.CheckPermissionResult
        }
    }
}

extension OryContracts2.RelationTuples.Check: HTTP.Interface {}

extension OryContracts2.RelationTuples.Check.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "relation-tuples/check"
        HTTP.Query.form(OryContracts2.RelationTuples.Check.Request.GetQuery.self)
    }
}

extension OryContracts2.RelationTuples.Check.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "relation-tuples/check"
        HTTP.Query.form(OryContracts2.RelationTuples.Check.Request.CreateQuery.self)
        HTTP.Body.json(OryContracts2.RelationTuples.Check.Request.Create.self)
    }
}

extension OryContracts2.RelationTuples.Check {
    public enum Request {}
}

extension OryContracts2.RelationTuples.Check.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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
        @Named("max-depth")
        public var maxDepth: Int64?

        public init(
            namespace: String? = nil,
            object: String? = nil,
            relation: String? = nil,
            subjectId: String? = nil,
            subjectSetNamespace: String? = nil,
            subjectSetObject: String? = nil,
            subjectSetRelation: String? = nil,
            maxDepth: Int64? = nil
        ) {
            self.namespace = namespace
            self.object = object
            self.relation = relation
            self.subjectId = subjectId
            self.subjectSetNamespace = subjectSetNamespace
            self.subjectSetObject = subjectSetObject
            self.subjectSetRelation = subjectSetRelation
            self.maxDepth = maxDepth
        }
    }
}

extension OryContracts2.RelationTuples.Check.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("max-depth")
        public var maxDepth: Int64?

        public init(maxDepth: Int64? = nil) {
            self.maxDepth = maxDepth
        }
    }
}

extension OryContracts2.RelationTuples.Check.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var namespace: String?
        public var object: String?
        public var relation: String?
        public var subjectId: String?
        public var subjectSet: Ory.SubjectSet?

        public init(namespace: String? = nil, object: String? = nil, relation: String? = nil, subjectId: String? = nil, subjectSet: Ory.SubjectSet? = nil) {
            self.namespace = namespace
            self.object = object
            self.relation = relation
            self.subjectId = subjectId
            self.subjectSet = subjectSet
        }
    }
}
