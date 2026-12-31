public import JSON
import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Oauth2.Auth.Requests.Login {
    public struct Accept: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests.Login {
    public var accept: Ory.Path.Admin.Oauth2.Auth.Requests.Login.Accept { .init(contract: contract) }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests.Login.Accept {
    public func replace(
        loginChallenge: String,
        subject: String,
        acr: String? = nil,
        amr: [String]? = nil,
        context: JSON? = nil,
        extendSessionLifespan: Bool? = nil,
        forceSubjectIdentifier: String? = nil,
        identityProviderSessionId: String? = nil,
        remember: Bool? = nil,
        rememberFor: Int64? = nil
    ) async throws(Ory.Failure) -> Ory.OAuth2RedirectTo {
        try await self.contract.admin.oauth2.auth.requests.login.accept.replace(
            OryContracts1.Admin.Oauth2.Auth.Requests.Login.Accept.Request.ReplaceQuery(loginChallenge: loginChallenge),
            OryContracts1.Admin.Oauth2.Auth.Requests.Login.Accept.Request.Replace(
                subject: subject,
                acr: acr,
                amr: amr,
                context: context,
                extendSessionLifespan: extendSessionLifespan,
                forceSubjectIdentifier: forceSubjectIdentifier,
                identityProviderSessionId: identityProviderSessionId,
                remember: remember,
                rememberFor: rememberFor
            )
        )
    }
}
