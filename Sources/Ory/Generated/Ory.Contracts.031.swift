public import JSON
import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Oauth2.Auth.Requests.Consent {
    public struct Accept: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests.Consent {
    public var accept: Ory.Path.Admin.Oauth2.Auth.Requests.Consent.Accept { .init(contract: contract) }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests.Consent.Accept {
    public func replace(
        consentChallenge: String,
        context: JSON? = nil,
        grantAccessTokenAudience: [String]? = nil,
        grantScope: [String]? = nil,
        remember: Bool? = nil,
        rememberFor: Int64? = nil,
        session: Ory.AcceptOAuth2ConsentRequestSession? = nil
    ) async throws(Ory.Failure) -> Ory.OAuth2RedirectTo {
        try await self.contract.admin.oauth2.auth.requests.consent.accept.replace(
            OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Accept.Request.ReplaceQuery(consentChallenge: consentChallenge),
            OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Accept.Request.Replace(
                context: context,
                grantAccessTokenAudience: grantAccessTokenAudience,
                grantScope: grantScope,
                remember: remember,
                rememberFor: rememberFor,
                session: session
            )
        )
    }
}
