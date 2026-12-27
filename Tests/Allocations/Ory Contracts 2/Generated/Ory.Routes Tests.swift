#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Ory_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("OryContracts2.Projects.Eventstreams.List.route", expected: 3) { Benchmark.consume(OryContracts2.Projects.Eventstreams.List.route) }
            Self.record("OryContracts2.Projects.Eventstreams.Create.route", expected: 3) { Benchmark.consume(OryContracts2.Projects.Eventstreams.Create.route) }
            Self.record("OryContracts2.Projects.Eventstreams.Replace.route", expected: 3) { Benchmark.consume(OryContracts2.Projects.Eventstreams.Replace.route) }
            Self.record("OryContracts2.Projects.Eventstreams.Delete.route", expected: 3) { Benchmark.consume(OryContracts2.Projects.Eventstreams.Delete.route) }
            Self.record("OryContracts2.Projects.Opl.Validate.Create.route", expected: 3) { Benchmark.consume(OryContracts2.Projects.Opl.Validate.Create.route) }
            Self.record("OryContracts2.Projects.Organizations.OnboardingPortalLinks.List.route", expected: 4) {
                Benchmark.consume(OryContracts2.Projects.Organizations.OnboardingPortalLinks.List.route)
            }
            Self.record("OryContracts2.Projects.Organizations.OnboardingPortalLinks.Create.route", expected: 4) {
                Benchmark.consume(OryContracts2.Projects.Organizations.OnboardingPortalLinks.Create.route)
            }
            Self.record("OryContracts2.Projects.Organizations.OnboardingPortalLinks.Update.route", expected: 4) {
                Benchmark.consume(OryContracts2.Projects.Organizations.OnboardingPortalLinks.Update.route)
            }
            Self.record("OryContracts2.Projects.Organizations.OnboardingPortalLinks.Delete.route", expected: 4) {
                Benchmark.consume(OryContracts2.Projects.Organizations.OnboardingPortalLinks.Delete.route)
            }
            Self.record("OryContracts2.Projects.Organizations.List.route", expected: 3) { Benchmark.consume(OryContracts2.Projects.Organizations.List.route) }
            Self.record("OryContracts2.Projects.Organizations.Create.route", expected: 3) { Benchmark.consume(OryContracts2.Projects.Organizations.Create.route) }
            Self.record("OryContracts2.Projects.Organizations.Get.route", expected: 3) { Benchmark.consume(OryContracts2.Projects.Organizations.Get.route) }
            Self.record("OryContracts2.Projects.Organizations.Replace.route", expected: 3) { Benchmark.consume(OryContracts2.Projects.Organizations.Replace.route) }
            Self.record("OryContracts2.Projects.Organizations.Delete.route", expected: 3) { Benchmark.consume(OryContracts2.Projects.Organizations.Delete.route) }
            Self.record("OryContracts2.Projects.Revision.Update.route", expected: 3) { Benchmark.consume(OryContracts2.Projects.Revision.Update.route) }
            Self.record("OryContracts2.Projects.Members.List.route", expected: 3) { Benchmark.consume(OryContracts2.Projects.Members.List.route) }
            Self.record("OryContracts2.Projects.Members.Delete.route", expected: 3) { Benchmark.consume(OryContracts2.Projects.Members.Delete.route) }
            Self.record("OryContracts2.Projects.Tokens.List.route", expected: 3) { Benchmark.consume(OryContracts2.Projects.Tokens.List.route) }
            Self.record("OryContracts2.Projects.Tokens.Create.route", expected: 3) { Benchmark.consume(OryContracts2.Projects.Tokens.Create.route) }
            Self.record("OryContracts2.Projects.Tokens.Delete.route", expected: 3) { Benchmark.consume(OryContracts2.Projects.Tokens.Delete.route) }
            Self.record("OryContracts2.Projects.List.route", expected: 2) { Benchmark.consume(OryContracts2.Projects.List.route) }
            Self.record("OryContracts2.Projects.Create.route", expected: 2) { Benchmark.consume(OryContracts2.Projects.Create.route) }
            Self.record("OryContracts2.Projects.Get.route", expected: 2) { Benchmark.consume(OryContracts2.Projects.Get.route) }
            Self.record("OryContracts2.Projects.Replace.route", expected: 2) { Benchmark.consume(OryContracts2.Projects.Replace.route) }
            Self.record("OryContracts2.Projects.Update.route", expected: 2) { Benchmark.consume(OryContracts2.Projects.Update.route) }
            Self.record("OryContracts2.Projects.Delete.route", expected: 2) { Benchmark.consume(OryContracts2.Projects.Delete.route) }
            Self.record("OryContracts2.RelationTuples.Batch.Check.Create.route", expected: 2) { Benchmark.consume(OryContracts2.RelationTuples.Batch.Check.Create.route) }
            Self.record("OryContracts2.RelationTuples.Check.Openapi.Get.route", expected: 2) { Benchmark.consume(OryContracts2.RelationTuples.Check.Openapi.Get.route) }
            Self.record("OryContracts2.RelationTuples.Check.Openapi.Create.route", expected: 2) { Benchmark.consume(OryContracts2.RelationTuples.Check.Openapi.Create.route) }
            Self.record("OryContracts2.RelationTuples.Check.Get.route", expected: 2) { Benchmark.consume(OryContracts2.RelationTuples.Check.Get.route) }
            Self.record("OryContracts2.RelationTuples.Check.Create.route", expected: 2) { Benchmark.consume(OryContracts2.RelationTuples.Check.Create.route) }
            Self.record("OryContracts2.RelationTuples.Expand.Get.route", expected: 2) { Benchmark.consume(OryContracts2.RelationTuples.Expand.Get.route) }
            Self.record("OryContracts2.RelationTuples.List.route", expected: 2) { Benchmark.consume(OryContracts2.RelationTuples.List.route) }
            Self.record("OryContracts2.Schemas.List.route", expected: 2) { Benchmark.consume(OryContracts2.Schemas.List.route) }
            Self.record("OryContracts2.Schemas.Get.route", expected: 2) { Benchmark.consume(OryContracts2.Schemas.Get.route) }
            Self.record("OryContracts2.SelfService.Errors.Get.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Errors.Get.route) }
            Self.record("OryContracts2.SelfService.FedCm.Parameters.Get.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.FedCm.Parameters.Get.route) }
            Self.record("OryContracts2.SelfService.FedCm.Token.Update.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.FedCm.Token.Update.route) }
            Self.record("OryContracts2.SelfService.Login.Api.Get.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Login.Api.Get.route) }
            Self.record("OryContracts2.SelfService.Login.Browser.Get.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Login.Browser.Get.route) }
            Self.record("OryContracts2.SelfService.Login.Flows.Get.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Login.Flows.Get.route) }
            Self.record("OryContracts2.SelfService.Login.Test.Delete.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Login.Test.Delete.route) }
            Self.record("OryContracts2.SelfService.Login.Update.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Login.Update.route) }
            Self.record("OryContracts2.SelfService.Logout.Api.Delete.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Logout.Api.Delete.route) }
            Self.record("OryContracts2.SelfService.Logout.Browser.Get.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Logout.Browser.Get.route) }
            Self.record("OryContracts2.SelfService.Logout.Get.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Logout.Get.route) }
            Self.record("OryContracts2.SelfService.Methods.Saml.Acs.Create.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Methods.Saml.Acs.Create.route) }
            Self.record("OryContracts2.SelfService.Methods.Saml.AuthnRequest.Get.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Methods.Saml.AuthnRequest.Get.route) }
            Self.record("OryContracts2.SelfService.Methods.Saml.IdpInitiated.Get.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Methods.Saml.IdpInitiated.Get.route) }
            Self.record("OryContracts2.SelfService.Methods.Saml.Init.Get.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Methods.Saml.Init.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("OryContracts2.SelfService.Methods.Saml.Init.Create.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Methods.Saml.Init.Create.route) }
            Self.record("OryContracts2.SelfService.Methods.Saml.Metadata.Get.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Methods.Saml.Metadata.Get.route) }
            Self.record("OryContracts2.SelfService.Methods.Saml.Metadata.GetProvider.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Methods.Saml.Metadata.GetProvider.route) }
            Self.record("OryContracts2.SelfService.Recovery.Api.Get.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Recovery.Api.Get.route) }
            Self.record("OryContracts2.SelfService.Recovery.Browser.Get.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Recovery.Browser.Get.route) }
            Self.record("OryContracts2.SelfService.Recovery.Flows.Get.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Recovery.Flows.Get.route) }
            Self.record("OryContracts2.SelfService.Recovery.Update.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Recovery.Update.route) }
            Self.record("OryContracts2.SelfService.Registration.Api.Get.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Registration.Api.Get.route) }
            Self.record("OryContracts2.SelfService.Registration.Browser.Get.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Registration.Browser.Get.route) }
            Self.record("OryContracts2.SelfService.Registration.Flows.Get.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Registration.Flows.Get.route) }
            Self.record("OryContracts2.SelfService.Registration.Update.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Registration.Update.route) }
            Self.record("OryContracts2.SelfService.Settings.Api.Get.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Settings.Api.Get.route) }
            Self.record("OryContracts2.SelfService.Settings.Browser.Get.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Settings.Browser.Get.route) }
            Self.record("OryContracts2.SelfService.Settings.Flows.Get.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Settings.Flows.Get.route) }
            Self.record("OryContracts2.SelfService.Settings.Update.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Settings.Update.route) }
            Self.record("OryContracts2.SelfService.Verification.Api.Get.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Verification.Api.Get.route) }
            Self.record("OryContracts2.SelfService.Verification.Browser.Get.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Verification.Browser.Get.route) }
            Self.record("OryContracts2.SelfService.Verification.Flows.Get.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Verification.Flows.Get.route) }
            Self.record("OryContracts2.SelfService.Verification.Update.route", expected: 2) { Benchmark.consume(OryContracts2.SelfService.Verification.Update.route) }
            Self.record("OryContracts2.Sessions.TokenExchange.Get.route", expected: 2) { Benchmark.consume(OryContracts2.Sessions.TokenExchange.Get.route) }
            Self.record("OryContracts2.Sessions.Whoami.Get.route", expected: 2) { Benchmark.consume(OryContracts2.Sessions.Whoami.Get.route) }
            Self.record("OryContracts2.Sessions.List.route", expected: 2) { Benchmark.consume(OryContracts2.Sessions.List.route) }
            Self.record("OryContracts2.Sessions.DeleteHeaders.route", expected: 2) { Benchmark.consume(OryContracts2.Sessions.DeleteHeaders.route) }
            Self.record("OryContracts2.Sessions.DeleteId.route", expected: 2) { Benchmark.consume(OryContracts2.Sessions.DeleteId.route) }
            Self.record("OryContracts2.Userinfo.Get.route", expected: 2) { Benchmark.consume(OryContracts2.Userinfo.Get.route) }
            Self.record("OryContracts2.V2alpha1.Admin.ApiKeys.BatchVerify.route", expected: 3) { Benchmark.consume(OryContracts2.V2alpha1.Admin.ApiKeys.BatchVerify.route) }
            Self.record("OryContracts2.V2alpha1.Admin.ApiKeys.Derive.route", expected: 2) { Benchmark.consume(OryContracts2.V2alpha1.Admin.ApiKeys.Derive.route) }
            Self.record("OryContracts2.V2alpha1.Admin.ApiKeys.Verify.route", expected: 2) { Benchmark.consume(OryContracts2.V2alpha1.Admin.ApiKeys.Verify.route) }
            Self.record("OryContracts2.V2alpha1.Admin.ImportedApiKeys.List.route", expected: 2) { Benchmark.consume(OryContracts2.V2alpha1.Admin.ImportedApiKeys.List.route) }
            Self.record("OryContracts2.V2alpha1.Admin.ImportedApiKeys.Create.route", expected: 2) { Benchmark.consume(OryContracts2.V2alpha1.Admin.ImportedApiKeys.Create.route) }
            Self.record("OryContracts2.V2alpha1.Admin.ImportedApiKeys.Get.route", expected: 2) { Benchmark.consume(OryContracts2.V2alpha1.Admin.ImportedApiKeys.Get.route) }
            Self.record("OryContracts2.V2alpha1.Admin.ImportedApiKeys.Update.route", expected: 2) { Benchmark.consume(OryContracts2.V2alpha1.Admin.ImportedApiKeys.Update.route) }
            Self.record("OryContracts2.V2alpha1.Admin.ImportedApiKeys.Delete.route", expected: 2) { Benchmark.consume(OryContracts2.V2alpha1.Admin.ImportedApiKeys.Delete.route) }
            Self.record("OryContracts2.V2alpha1.Admin.ImportedApiKeys.Revoke.route", expected: 2) { Benchmark.consume(OryContracts2.V2alpha1.Admin.ImportedApiKeys.Revoke.route) }
            Self.record("OryContracts2.V2alpha1.Admin.ImportedApiKeys.BatchCreate.route", expected: 3) { Benchmark.consume(OryContracts2.V2alpha1.Admin.ImportedApiKeys.BatchCreate.route) }
            Self.record("OryContracts2.V2alpha1.Admin.IssuedApiKeys.List.route", expected: 2) { Benchmark.consume(OryContracts2.V2alpha1.Admin.IssuedApiKeys.List.route) }
            Self.record("OryContracts2.V2alpha1.Admin.IssuedApiKeys.Create.route", expected: 2) { Benchmark.consume(OryContracts2.V2alpha1.Admin.IssuedApiKeys.Create.route) }
            Self.record("OryContracts2.V2alpha1.Admin.IssuedApiKeys.Get.route", expected: 2) { Benchmark.consume(OryContracts2.V2alpha1.Admin.IssuedApiKeys.Get.route) }
            Self.record("OryContracts2.V2alpha1.Admin.IssuedApiKeys.Update.route", expected: 2) { Benchmark.consume(OryContracts2.V2alpha1.Admin.IssuedApiKeys.Update.route) }
            Self.record("OryContracts2.V2alpha1.Admin.IssuedApiKeys.Revoke.route", expected: 2) { Benchmark.consume(OryContracts2.V2alpha1.Admin.IssuedApiKeys.Revoke.route) }
            Self.record("OryContracts2.V2alpha1.Admin.IssuedApiKeys.Rotate.route", expected: 2) { Benchmark.consume(OryContracts2.V2alpha1.Admin.IssuedApiKeys.Rotate.route) }
            Self.record("OryContracts2.V2alpha1.ApiKeys.SelfRevoke.route", expected: 3) { Benchmark.consume(OryContracts2.V2alpha1.ApiKeys.SelfRevoke.route) }
            Self.record("OryContracts2.V2alpha1.DerivedKeys.JwksJson.Get.route", expected: 2) { Benchmark.consume(OryContracts2.V2alpha1.DerivedKeys.JwksJson.Get.route) }
        }
    }
#endif
