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

extension OryContracts2.RelationTuples.Batch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Check: Check.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: OryContracts2.RelationTuples.Batch.Check.Request.CreateQuery,
                _ request: OryContracts2.RelationTuples.Batch.Check.Request.Create
            ) async throws(Ory.Failure) -> Ory.BatchCheckPermissionResult
        }
    }
}

extension OryContracts2.RelationTuples.Batch.Check: HTTP.Interface {}

extension OryContracts2.RelationTuples.Batch.Check.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "relation-tuples/batch/check"
        HTTP.Query.form(OryContracts2.RelationTuples.Batch.Check.Request.CreateQuery.self)
        HTTP.Body.json(OryContracts2.RelationTuples.Batch.Check.Request.Create.self)
    }
}

extension OryContracts2.RelationTuples.Batch.Check {
    public enum Request {}
}

extension OryContracts2.RelationTuples.Batch.Check.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("max-depth")
        public var maxDepth: Int64?

        public init(maxDepth: Int64? = nil) {
            self.maxDepth = maxDepth
        }
    }
}

extension OryContracts2.RelationTuples.Batch.Check.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var tuples: [Ory.Relationship]?

        public init(tuples: [Ory.Relationship]? = nil) {
            self.tuples = tuples
        }
    }
}
