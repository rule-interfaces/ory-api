public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts1.Opl {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Syntax: Syntax.Interface, Sendable {
        public protocol Interface {
            var check: OryContracts1.Opl.Syntax.Check { get }
        }
    }
}

extension OryContracts1.Opl.Syntax: HTTP.Interface {}
