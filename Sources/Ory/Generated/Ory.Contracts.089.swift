public import Coder
public import IETF_RFC_3339
import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.Projects.Item.Organization {
    public struct OnboardingPortalLink: Sendable {
        package let contract: OryContracts.API
        package let projectId: String
        package let organizationId: String
        package let onboardingPortalLinkId: String
    }
}

extension Ory.Path.Projects.Item.Organization {
    public func onboardingPortalLink(_ onboardingPortalLinkId: String) -> Ory.Path.Projects.Item.Organization.OnboardingPortalLink {
        .init(contract: contract, projectId: projectId, organizationId: organizationId, onboardingPortalLinkId: onboardingPortalLinkId)
    }
}

extension Ory.Path.Projects.Item.Organization.OnboardingPortalLink {
    public func update(enableScim: Bool, enableSso: Bool, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(Ory.Failure) -> Ory.OnboardingPortalLink {
        try await self.contract.projects.organizations.onboardingPortalLinks.update(
            projectId: self.projectId,
            organizationId: self.organizationId,
            onboardingPortalLinkId: self.onboardingPortalLinkId,
            OryContracts2.Projects.Organizations.OnboardingPortalLinks.Request.Update(enableScim: enableScim, enableSso: enableSso, expiresAt: expiresAt)
        )
    }

    public func delete() async throws(Ory.Failure) {
        try await self.contract.projects.organizations.onboardingPortalLinks.delete(projectId: self.projectId, organizationId: self.organizationId, onboardingPortalLinkId: self.onboardingPortalLinkId)
    }
}
