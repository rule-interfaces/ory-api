public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts2.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Opl: Opl.Interface, Sendable {
        public protocol Interface {
            var validate: OryContracts2.Projects.Opl.Validate { get }
        }
    }
}

extension OryContracts2.Projects.Opl: HTTP.Interface {}
