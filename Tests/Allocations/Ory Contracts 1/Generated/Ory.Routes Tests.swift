#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Ory_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("OryContracts1.WellKnown.ChangePassword.Get.route", expected: 2) { Benchmark.consume(OryContracts1.WellKnown.ChangePassword.Get.route) }
            Self.record("OryContracts1.WellKnown.JwksJson.Get.route", expected: 2) { Benchmark.consume(OryContracts1.WellKnown.JwksJson.Get.route) }
            Self.record("OryContracts1.WellKnown.OpenidConfiguration.Get.route", expected: 3) { Benchmark.consume(OryContracts1.WellKnown.OpenidConfiguration.Get.route) }
            Self.record("OryContracts1.WellKnown.WebauthnJs.Get.route", expected: 2) { Benchmark.consume(OryContracts1.WellKnown.WebauthnJs.Get.route) }
            Self.record("OryContracts1.WellKnown.Webauthn.Get.route", expected: 2) { Benchmark.consume(OryContracts1.WellKnown.Webauthn.Get.route) }
            Self.record("OryContracts1.Admin.Clients.Lifespans.Replace.route", expected: 3) { Benchmark.consume(OryContracts1.Admin.Clients.Lifespans.Replace.route) }
            Self.record("OryContracts1.Admin.Clients.Secrets.Rotate.Create.route", expected: 3) { Benchmark.consume(OryContracts1.Admin.Clients.Secrets.Rotate.Create.route) }
            Self.record("OryContracts1.Admin.Clients.Secrets.Rotate.Delete.route", expected: 3) { Benchmark.consume(OryContracts1.Admin.Clients.Secrets.Rotate.Delete.route) }
            Self.record("OryContracts1.Admin.Clients.List.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Clients.List.route) }
            Self.record("OryContracts1.Admin.Clients.Create.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Clients.Create.route) }
            Self.record("OryContracts1.Admin.Clients.Get.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Clients.Get.route) }
            Self.record("OryContracts1.Admin.Clients.Replace.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Clients.Replace.route) }
            Self.record("OryContracts1.Admin.Clients.Update.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Clients.Update.route) }
            Self.record("OryContracts1.Admin.Clients.Delete.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Clients.Delete.route) }
            Self.record("OryContracts1.Admin.Courier.Messages.List.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Courier.Messages.List.route) }
            Self.record("OryContracts1.Admin.Courier.Messages.Get.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Courier.Messages.Get.route) }
            Self.record("OryContracts1.Admin.Identities.By.External.Get.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Identities.By.External.Get.route) }
            Self.record("OryContracts1.Admin.Identities.Credentials.Delete.route", expected: 3) { Benchmark.consume(OryContracts1.Admin.Identities.Credentials.Delete.route) }
            Self.record("OryContracts1.Admin.Identities.Sessions.List.route", expected: 3) { Benchmark.consume(OryContracts1.Admin.Identities.Sessions.List.route) }
            Self.record("OryContracts1.Admin.Identities.Sessions.Delete.route", expected: 3) { Benchmark.consume(OryContracts1.Admin.Identities.Sessions.Delete.route) }
            Self.record("OryContracts1.Admin.Identities.List.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Identities.List.route) }
            Self.record("OryContracts1.Admin.Identities.Create.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Identities.Create.route) }
            Self.record("OryContracts1.Admin.Identities.UpdateRequest.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Identities.UpdateRequest.route) }
            Self.record("OryContracts1.Admin.Identities.Get.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Identities.Get.route) }
            Self.record("OryContracts1.Admin.Identities.Replace.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Identities.Replace.route) }
            Self.record("OryContracts1.Admin.Identities.UpdateId.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Identities.UpdateId.route) }
            Self.record("OryContracts1.Admin.Identities.Delete.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Identities.Delete.route) }
            Self.record("OryContracts1.Admin.Keys.GetSet.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Keys.GetSet.route) }
            Self.record("OryContracts1.Admin.Keys.Create.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Keys.Create.route) }
            Self.record("OryContracts1.Admin.Keys.ReplaceSetRequest.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Keys.ReplaceSetRequest.route) }
            Self.record("OryContracts1.Admin.Keys.DeleteSet.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Keys.DeleteSet.route) }
            Self.record("OryContracts1.Admin.Keys.GetSetKid.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Keys.GetSetKid.route) }
            Self.record("OryContracts1.Admin.Keys.ReplaceSetKid.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Keys.ReplaceSetKid.route) }
            Self.record("OryContracts1.Admin.Keys.DeleteSetKid.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Keys.DeleteSetKid.route) }
            Self.record("OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Accept.Replace.route", expected: 2) {
                Benchmark.consume(OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Accept.Replace.route)
            }
            Self.record("OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Reject.Replace.route", expected: 2) {
                Benchmark.consume(OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Reject.Replace.route)
            }
            Self.record("OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Get.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Get.route) }
            Self.record("OryContracts1.Admin.Oauth2.Auth.Requests.Device.Accept.Replace.route", expected: 2) {
                Benchmark.consume(OryContracts1.Admin.Oauth2.Auth.Requests.Device.Accept.Replace.route)
            }
            Self.record("OryContracts1.Admin.Oauth2.Auth.Requests.Login.Accept.Replace.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Oauth2.Auth.Requests.Login.Accept.Replace.route) }
            Self.record("OryContracts1.Admin.Oauth2.Auth.Requests.Login.Reject.Replace.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Oauth2.Auth.Requests.Login.Reject.Replace.route) }
            Self.record("OryContracts1.Admin.Oauth2.Auth.Requests.Login.Get.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Oauth2.Auth.Requests.Login.Get.route) }
            Self.record("OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Accept.Replace.route", expected: 2) {
                Benchmark.consume(OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Accept.Replace.route)
            }
            Self.record("OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Reject.Replace.route", expected: 2) {
                Benchmark.consume(OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Reject.Replace.route)
            }
            Self.record("OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Get.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Get.route) }
            Self.record("OryContracts1.Admin.Oauth2.Auth.Sessions.Consent.List.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Oauth2.Auth.Sessions.Consent.List.route) }
            Self.record("OryContracts1.Admin.Oauth2.Auth.Sessions.Consent.Delete.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Oauth2.Auth.Sessions.Consent.Delete.route) }
            Self.record("OryContracts1.Admin.Oauth2.Auth.Sessions.Login.Delete.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Oauth2.Auth.Sessions.Login.Delete.route) }
            Self.record("OryContracts1.Admin.Oauth2.Introspect.Create.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Oauth2.Introspect.Create.route) }
            Self.record("OryContracts1.Admin.Oauth2.Tokens.Delete.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Oauth2.Tokens.Delete.route) }
            Self.record("OryContracts1.Admin.Recovery.Code.Create.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Recovery.Code.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("OryContracts1.Admin.Recovery.Link.Create.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Recovery.Link.Create.route) }
            Self.record("OryContracts1.Admin.RelationTuples.Create.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.RelationTuples.Create.route) }
            Self.record("OryContracts1.Admin.RelationTuples.Update.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.RelationTuples.Update.route) }
            Self.record("OryContracts1.Admin.RelationTuples.Delete.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.RelationTuples.Delete.route) }
            Self.record("OryContracts1.Admin.Sessions.Extend.Update.route", expected: 3) { Benchmark.consume(OryContracts1.Admin.Sessions.Extend.Update.route) }
            Self.record("OryContracts1.Admin.Sessions.List.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Sessions.List.route) }
            Self.record("OryContracts1.Admin.Sessions.Manage.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Sessions.Manage.route) }
            Self.record("OryContracts1.Admin.Sessions.Get.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Sessions.Get.route) }
            Self.record("OryContracts1.Admin.Sessions.Delete.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Sessions.Delete.route) }
            Self.record("OryContracts1.Admin.TestLoginFlows.Create.route", expected: 3) { Benchmark.consume(OryContracts1.Admin.TestLoginFlows.Create.route) }
            Self.record("OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.List.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.List.route) }
            Self.record("OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Create.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Create.route) }
            Self.record("OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Get.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Get.route) }
            Self.record("OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Delete.route", expected: 2) { Benchmark.consume(OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers.Delete.route) }
            Self.record("OryContracts1.Credentials.Create.route", expected: 2) { Benchmark.consume(OryContracts1.Credentials.Create.route) }
            Self.record("OryContracts1.Elements.Configuration.Get.route", expected: 2) { Benchmark.consume(OryContracts1.Elements.Configuration.Get.route) }
            Self.record("OryContracts1.Namespaces.List.route", expected: 2) { Benchmark.consume(OryContracts1.Namespaces.List.route) }
            Self.record("OryContracts1.Oauth2.Auth.Get.route", expected: 2) { Benchmark.consume(OryContracts1.Oauth2.Auth.Get.route) }
            Self.record("OryContracts1.Oauth2.Device.Auth.Create.route", expected: 2) { Benchmark.consume(OryContracts1.Oauth2.Device.Auth.Create.route) }
            Self.record("OryContracts1.Oauth2.Device.Verify.Get.route", expected: 2) { Benchmark.consume(OryContracts1.Oauth2.Device.Verify.Get.route) }
            Self.record("OryContracts1.Oauth2.Register.Create.route", expected: 2) { Benchmark.consume(OryContracts1.Oauth2.Register.Create.route) }
            Self.record("OryContracts1.Oauth2.Register.Get.route", expected: 2) { Benchmark.consume(OryContracts1.Oauth2.Register.Get.route) }
            Self.record("OryContracts1.Oauth2.Register.Replace.route", expected: 2) { Benchmark.consume(OryContracts1.Oauth2.Register.Replace.route) }
            Self.record("OryContracts1.Oauth2.Register.Delete.route", expected: 2) { Benchmark.consume(OryContracts1.Oauth2.Register.Delete.route) }
            Self.record("OryContracts1.Oauth2.Revoke.Create.route", expected: 2) { Benchmark.consume(OryContracts1.Oauth2.Revoke.Create.route) }
            Self.record("OryContracts1.Oauth2.Sessions.Logout.Get.route", expected: 2) { Benchmark.consume(OryContracts1.Oauth2.Sessions.Logout.Get.route) }
            Self.record("OryContracts1.Oauth2.Token.Create.route", expected: 2) { Benchmark.consume(OryContracts1.Oauth2.Token.Create.route) }
            Self.record("OryContracts1.Opl.Syntax.Check.Create.route", expected: 2) { Benchmark.consume(OryContracts1.Opl.Syntax.Check.Create.route) }
        }
    }
#endif
