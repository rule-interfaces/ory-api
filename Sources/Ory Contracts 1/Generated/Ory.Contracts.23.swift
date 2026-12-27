public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OryContracts1.Admin.Oauth2.Auth.Requests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Device: Device.Interface, Sendable {
        public protocol Interface {
            var accept: OryContracts1.Admin.Oauth2.Auth.Requests.Device.Accept { get }
        }
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Device: HTTP.Interface {}
