public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts1.Oauth2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Device: Device.Interface, Sendable {
        public protocol Interface {
            var auth: OryContracts1.Oauth2.Device.Auth { get }
            var verify: OryContracts1.Oauth2.Device.Verify { get }
        }
    }
}

extension OryContracts1.Oauth2.Device: HTTP.Interface {}
