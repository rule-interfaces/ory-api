public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Ory_Types

extension OryContracts2.V2alpha1.DerivedKeys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct JwksJson: JwksJson.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Ory.Failure) -> Ory.GetJWKSResponse
        }
    }
}

extension OryContracts2.V2alpha1.DerivedKeys.JwksJson: HTTP.Interface {}

extension OryContracts2.V2alpha1.DerivedKeys.JwksJson.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2alpha1/derivedKeys/jwks.json"
    }
}
