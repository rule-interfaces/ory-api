import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Oauth2.Auth.Requests.Consent {
    public struct Reject: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests.Consent {
    public var reject: Ory.Path.Admin.Oauth2.Auth.Requests.Consent.Reject { .init(contract: contract) }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests.Consent.Reject {
    public func replace(
        consentChallenge: String,
        error: String? = nil,
        errorDebug: String? = nil,
        errorDescription: String? = nil,
        errorHint: String? = nil,
        statusCode: Int64? = nil
    ) async throws(Ory.Failure) -> Ory.OAuth2RedirectTo {
        try await self.contract.admin.oauth2.auth.requests.consent.reject.replace(
            OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Reject.Request.ReplaceQuery(consentChallenge: consentChallenge),
            OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Reject.Request.Replace(
                error: error,
                errorDebug: errorDebug,
                errorDescription: errorDescription,
                errorHint: errorHint,
                statusCode: statusCode
            )
        )
    }
}
