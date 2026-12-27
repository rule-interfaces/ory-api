public import HTTP
public import HTTP_Router_Reply
public import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Oauth2 {
    public struct Auth: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Oauth2 {
    public var auth: Ory.Path.Oauth2.Auth { .init(contract: contract) }
}

extension Ory.Path.Oauth2.Auth {
    public func get(
        resource: [String]? = nil,
        responseType: String? = nil,
        clientId: String? = nil,
        redirectUri: String? = nil,
        scope: String? = nil,
        state: String? = nil,
        nonce: String? = nil,
        codeChallenge: String? = nil,
        codeChallengeMethod: String? = nil,
        responseMode: String? = nil,
        audience: String? = nil,
        prompt: String? = nil,
        maxAge: Int64? = nil,
        idTokenHint: String? = nil,
        loginHint: String? = nil,
        acrValues: String? = nil,
        uiLocales: String? = nil,
        display: String? = nil,
        request: String? = nil,
        requestUri: String? = nil,
        identitySchema: String? = nil
    ) async throws(Ory.Failure) -> OryContracts1.Oauth2.Auth.Reply.GetReply {
        try await self.contract.oauth2.auth.get(
            OryContracts1.Oauth2.Auth.Request.GetQuery(
                resource: resource,
                responseType: responseType,
                clientId: clientId,
                redirectUri: redirectUri,
                scope: scope,
                state: state,
                nonce: nonce,
                codeChallenge: codeChallenge,
                codeChallengeMethod: codeChallengeMethod,
                responseMode: responseMode,
                audience: audience,
                prompt: prompt,
                maxAge: maxAge,
                idTokenHint: idTokenHint,
                loginHint: loginHint,
                acrValues: acrValues,
                uiLocales: uiLocales,
                display: display,
                request: request,
                requestUri: requestUri,
                identitySchema: identitySchema
            )
        ).body
    }

    public func getReply(
        resource: [String]? = nil,
        responseType: String? = nil,
        clientId: String? = nil,
        redirectUri: String? = nil,
        scope: String? = nil,
        state: String? = nil,
        nonce: String? = nil,
        codeChallenge: String? = nil,
        codeChallengeMethod: String? = nil,
        responseMode: String? = nil,
        audience: String? = nil,
        prompt: String? = nil,
        maxAge: Int64? = nil,
        idTokenHint: String? = nil,
        loginHint: String? = nil,
        acrValues: String? = nil,
        uiLocales: String? = nil,
        display: String? = nil,
        request: String? = nil,
        requestUri: String? = nil,
        identitySchema: String? = nil
    ) async throws(Ory.Failure) -> HTTP.Reply.Message<OryContracts1.Oauth2.Auth.Reply.GetHeaders, OryContracts1.Oauth2.Auth.Reply.GetReply> {
        try await self.contract.oauth2.auth.get(
            OryContracts1.Oauth2.Auth.Request.GetQuery(
                resource: resource,
                responseType: responseType,
                clientId: clientId,
                redirectUri: redirectUri,
                scope: scope,
                state: state,
                nonce: nonce,
                codeChallenge: codeChallenge,
                codeChallengeMethod: codeChallengeMethod,
                responseMode: responseMode,
                audience: audience,
                prompt: prompt,
                maxAge: maxAge,
                idTokenHint: idTokenHint,
                loginHint: loginHint,
                acrValues: acrValues,
                uiLocales: uiLocales,
                display: display,
                request: request,
                requestUri: requestUri,
                identitySchema: identitySchema
            )
        )
    }
}
