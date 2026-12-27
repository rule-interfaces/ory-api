import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Oauth2.Auth.Requests {
    public struct Consent: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests {
    public var consent: Ory.Path.Admin.Oauth2.Auth.Requests.Consent { .init(contract: contract) }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests.Consent {
    public func get(consentChallenge: String) async throws(Ory.Failure) -> Ory.OAuth2ConsentRequest {
        try await self.contract.admin.oauth2.auth.requests.consent.get(OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Request.GetQuery(consentChallenge: consentChallenge))
    }
}
