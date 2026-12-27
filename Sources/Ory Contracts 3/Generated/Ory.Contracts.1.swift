public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ory_Types

extension OryContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Version: Version.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Ory.Failure) -> OryContracts3.Version.Reply.Get
        }
    }
}

extension OryContracts3.Version: HTTP.Interface {}

extension OryContracts3.Version.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "version"
    }
}

extension OryContracts3.Version {
    public enum Reply {}
}

extension OryContracts3.Version.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var version: String

        public init(version: String) {
            self.version = version
        }
    }
}
