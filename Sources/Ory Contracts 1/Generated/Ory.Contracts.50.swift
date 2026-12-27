public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ory_Types

extension OryContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credentials: Credentials.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OryContracts1.Credentials.Request.Create) async throws(Ory.Failure) -> Ory.VerifiableCredentialResponse
        }
    }
}

extension OryContracts1.Credentials: HTTP.Interface {}

extension OryContracts1.Credentials.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "credentials"
        HTTP.Body.json(OryContracts1.Credentials.Request.Create.self)
    }
}

extension OryContracts1.Credentials {
    public enum Request {}
}

extension OryContracts1.Credentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var format: String?
        public var proof: Ory.VerifiableCredentialProof?
        public var types: [String]?

        public init(format: String? = nil, proof: Ory.VerifiableCredentialProof? = nil, types: [String]? = nil) {
            self.format = format
            self.proof = proof
            self.types = types
        }
    }
}
