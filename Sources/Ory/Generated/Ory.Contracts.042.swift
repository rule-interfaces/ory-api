public import HTTP
public import HTTP_Router_Reply
public import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Oauth2.Auth.Sessions {
    public struct Consent: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Oauth2.Auth.Sessions {
    public var consent: Ory.Path.Admin.Oauth2.Auth.Sessions.Consent { .init(contract: contract) }
}

extension Ory.Path.Admin.Oauth2.Auth.Sessions.Consent {
    public func list(subject: String, pageSize: Int64? = nil, pageToken: String? = nil, loginSessionId: String? = nil) async throws(Ory.Failure) -> [Ory.OAuth2ConsentSession] {
        try await self.contract.admin.oauth2.auth.sessions.consent.list(
            OryContracts1.Admin.Oauth2.Auth.Sessions.Consent.Request.ListQuery(subject: subject, pageSize: pageSize, pageToken: pageToken, loginSessionId: loginSessionId)
        ).body
    }

    public func delete(subject: String? = nil, client: String? = nil, consentRequestId: String? = nil, all: Bool? = nil) async throws(Ory.Failure) {
        try await self.contract.admin.oauth2.auth.sessions.consent.delete(
            OryContracts1.Admin.Oauth2.Auth.Sessions.Consent.Request.DeleteQuery(subject: subject, client: client, consentRequestId: consentRequestId, all: all)
        )
    }

    public func listReply(
        subject: String,
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        loginSessionId: String? = nil
    ) async throws(Ory.Failure) -> HTTP.Reply.Message<OryContracts1.Admin.Oauth2.Auth.Sessions.Consent.Reply.ListHeaders, [Ory.OAuth2ConsentSession]> {
        try await self.contract.admin.oauth2.auth.sessions.consent.list(
            OryContracts1.Admin.Oauth2.Auth.Sessions.Consent.Request.ListQuery(subject: subject, pageSize: pageSize, pageToken: pageToken, loginSessionId: loginSessionId)
        )
    }
}
