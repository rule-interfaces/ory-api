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

extension OryContracts1.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RelationTuples: RelationTuples.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OryContracts1.Admin.RelationTuples.Request.Create) async throws(Ory.Failure) -> Ory.Relationship
            func update(_ request: [Ory.RelationshipPatch]) async throws(Ory.Failure)
            func delete(_ query: OryContracts1.Admin.RelationTuples.Request.DeleteQuery) async throws(Ory.Failure)
        }
    }
}

extension OryContracts1.Admin.RelationTuples: HTTP.Interface {}

extension OryContracts1.Admin.RelationTuples.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/relation-tuples"
        HTTP.Body.json(OryContracts1.Admin.RelationTuples.Request.Create.self)
    }
}

extension OryContracts1.Admin.RelationTuples.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "admin/relation-tuples"
        HTTP.Body.json([Ory.RelationshipPatch].self)
    }
}

extension OryContracts1.Admin.RelationTuples.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/relation-tuples"
        HTTP.Query.form(OryContracts1.Admin.RelationTuples.Request.DeleteQuery.self)
    }
}

extension OryContracts1.Admin.RelationTuples {
    public enum Request {}
}

extension OryContracts1.Admin.RelationTuples.Request {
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

extension OryContracts1.Admin.RelationTuples.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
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
            namespace: String? = nil,
            object: String? = nil,
            relation: String? = nil,
            subjectId: String? = nil,
            subjectSetNamespace: String? = nil,
            subjectSetObject: String? = nil,
            subjectSetRelation: String? = nil
        ) {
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
