public import Ory_Types

extension Ory {
    public struct Path: Sendable {
        package let contract: OryContracts.API

        public init(_ api: OryContracts.API) { contract = api }
    }
}
