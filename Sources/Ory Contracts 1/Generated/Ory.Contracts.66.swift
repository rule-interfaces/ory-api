public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Opl: Opl.Interface, Sendable {
        public protocol Interface {
            var syntax: OryContracts1.Opl.Syntax { get }
        }
    }
}

extension OryContracts1.Opl: HTTP.Interface {}
