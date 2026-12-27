public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts2.V2alpha1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DerivedKeys: DerivedKeys.Interface, Sendable {
        public protocol Interface {
            var jwksJson: OryContracts2.V2alpha1.DerivedKeys.JwksJson { get }
        }
    }
}

extension OryContracts2.V2alpha1.DerivedKeys: HTTP.Interface {}
