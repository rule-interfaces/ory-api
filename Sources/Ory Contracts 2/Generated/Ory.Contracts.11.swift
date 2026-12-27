public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts2.RelationTuples {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            var check: OryContracts2.RelationTuples.Batch.Check { get }
        }
    }
}

extension OryContracts2.RelationTuples.Batch: HTTP.Interface {}
