public import HTTP
public import HTTP_Router_Reply
public import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Oauth2.Device {
    public struct Verify: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Oauth2.Device {
    public var verify: Ory.Path.Oauth2.Device.Verify { .init(contract: contract) }
}

extension Ory.Path.Oauth2.Device.Verify {
    public func get(userCode: String? = nil, clientId: String? = nil, deviceVerifier: String? = nil, loginVerifier: String? = nil, consentVerifier: String? = nil) async throws(Ory.Failure) {
        _ = try await self.contract.oauth2.device.verify.get(
            OryContracts1.Oauth2.Device.Verify.Request.GetQuery(userCode: userCode, clientId: clientId, deviceVerifier: deviceVerifier, loginVerifier: loginVerifier, consentVerifier: consentVerifier)
        )
    }

    public func getReply(
        userCode: String? = nil,
        clientId: String? = nil,
        deviceVerifier: String? = nil,
        loginVerifier: String? = nil,
        consentVerifier: String? = nil
    ) async throws(Ory.Failure) -> HTTP.Reply.Message<OryContracts1.Oauth2.Device.Verify.Reply.GetHeaders, HTTP.Reply.Nothing> {
        try await self.contract.oauth2.device.verify.get(
            OryContracts1.Oauth2.Device.Verify.Request.GetQuery(userCode: userCode, clientId: clientId, deviceVerifier: deviceVerifier, loginVerifier: loginVerifier, consentVerifier: consentVerifier)
        )
    }
}
