import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Oauth2.Auth.Requests.Login {
    public struct Reject: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests.Login {
    public var reject: Ory.Path.Admin.Oauth2.Auth.Requests.Login.Reject { .init(contract: contract) }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests.Login.Reject {
    public func replace(
        loginChallenge: String,
        error: String? = nil,
        errorDebug: String? = nil,
        errorDescription: String? = nil,
        errorHint: String? = nil,
        statusCode: Int64? = nil
    ) async throws(Ory.Failure) -> Ory.OAuth2RedirectTo {
        try await self.contract.admin.oauth2.auth.requests.login.reject.replace(
            OryContracts1.Admin.Oauth2.Auth.Requests.Login.Reject.Request.ReplaceQuery(loginChallenge: loginChallenge),
            OryContracts1.Admin.Oauth2.Auth.Requests.Login.Reject.Request.Replace(
                error: error,
                errorDebug: errorDebug,
                errorDescription: errorDescription,
                errorHint: errorHint,
                statusCode: statusCode
            )
        )
    }
}
