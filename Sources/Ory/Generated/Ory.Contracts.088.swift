public import Coder
public import IETF_RFC_3339
import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.Projects.Item.Organization {
    public struct OnboardingPortalLinks: Sendable {
        package let contract: OryContracts.API
        package let projectId: String
        package let organizationId: String
    }
}

extension Ory.Path.Projects.Item.Organization {
    public var onboardingPortalLinks: Ory.Path.Projects.Item.Organization.OnboardingPortalLinks { .init(contract: contract, projectId: projectId, organizationId: organizationId) }
}

extension Ory.Path.Projects.Item.Organization.OnboardingPortalLinks {
    public func list() async throws(Ory.Failure) -> Ory.OrganizationOnboardingPortalLinksResponse {
        try await self.contract.projects.organizations.onboardingPortalLinks.list(projectId: self.projectId, organizationId: self.organizationId)
    }

    public func create(
        enableScim: Bool,
        enableSso: Bool,
        appleMapperUrl: String? = nil,
        auth0MapperUrl: String? = nil,
        customHostnameId: String? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        facebookMapperUrl: String? = nil,
        genericOidcMapperUrl: String? = nil,
        githubMapperUrl: String? = nil,
        gitlabMapperUrl: String? = nil,
        googleMapperUrl: String? = nil,
        microsoftMapperUrl: String? = nil,
        netidMapperUrl: String? = nil,
        proxyAcsUrl: String? = nil,
        proxyOidcRedirectUrl: String? = nil,
        proxySamlAudienceOverride: String? = nil,
        proxyScimServerUrl: String? = nil,
        samlMapperUrl: String? = nil,
        scimMapperUrl: String? = nil
    ) async throws(Ory.Failure) -> Ory.OnboardingPortalLink {
        try await self.contract.projects.organizations.onboardingPortalLinks.create(
            projectId: self.projectId,
            organizationId: self.organizationId,
            OryContracts2.Projects.Organizations.OnboardingPortalLinks.Request.Create(
                enableScim: enableScim,
                enableSso: enableSso,
                appleMapperUrl: appleMapperUrl,
                auth0MapperUrl: auth0MapperUrl,
                customHostnameId: customHostnameId,
                expiresAt: expiresAt,
                facebookMapperUrl: facebookMapperUrl,
                genericOidcMapperUrl: genericOidcMapperUrl,
                githubMapperUrl: githubMapperUrl,
                gitlabMapperUrl: gitlabMapperUrl,
                googleMapperUrl: googleMapperUrl,
                microsoftMapperUrl: microsoftMapperUrl,
                netidMapperUrl: netidMapperUrl,
                proxyAcsUrl: proxyAcsUrl,
                proxyOidcRedirectUrl: proxyOidcRedirectUrl,
                proxySamlAudienceOverride: proxySamlAudienceOverride,
                proxyScimServerUrl: proxyScimServerUrl,
                samlMapperUrl: samlMapperUrl,
                scimMapperUrl: scimMapperUrl
            )
        )
    }
}
