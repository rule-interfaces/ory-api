public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Trust.Grants.JwtBearer {
    public struct Issuers: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Trust.Grants.JwtBearer {
    public var issuers: Ory.Path.Admin.Trust.Grants.JwtBearer.Issuers { .init(contract: contract) }
}

extension Ory.Path.Admin.Trust.Grants.JwtBearer.Issuers {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil, issuer: String? = nil) async throws(Ory.Failure) -> [Ory.TrustedOAuth2JwtGrantIssuer] {
        try await self.contract.admin.trust.grants.jwtBearer.issuers.list(
            OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, issuer: issuer)
        ).body
    }

    public func create(
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        issuer: String,
        jwk: Ory.JsonWebKey,
        scope: [String],
        allowAnySubject: Bool? = nil,
        subject: String? = nil
    ) async throws(Ory.Failure) -> Ory.TrustedOAuth2JwtGrantIssuer {
        try await self.contract.admin.trust.grants.jwtBearer.issuers.create(
            OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Request.Create(expiresAt: expiresAt, issuer: issuer, jwk: jwk, scope: scope, allowAnySubject: allowAnySubject, subject: subject)
        )
    }

    public func listReply(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        issuer: String? = nil
    ) async throws(Ory.Failure) -> HTTP.Reply.Message<OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Reply.ListHeaders, [Ory.TrustedOAuth2JwtGrantIssuer]> {
        try await self.contract.admin.trust.grants.jwtBearer.issuers.list(
            OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, issuer: issuer)
        )
    }
}
