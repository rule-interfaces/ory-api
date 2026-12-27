# ory-api

An unofficial interface for the Ory API. Not affiliated with or endorsed by Ory.

Ory's API as a Swift interface package, generated from the vendor's description.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/ory-api", branch: "main")`
- `.product(name: "Ory", package: "ory-api")`
- `.product(name: "Ory HTTP Client", package: "ory-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Ory Test Support", package: "ory-api")`

## Products

- `Ory` (library)
- `Ory HTTP Client` (library)
- `Ory Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Ory

- `Ory.API` (typealias)
- `Ory.Key` (struct)
- `Ory.Path` (struct)
- `Ory.Path.Admin` (struct)
- `Ory.Path.Admin.Clients` (struct)
- `Ory.Path.Admin.Clients.Item` (struct)
- `Ory.Path.Admin.Clients.Item.Lifespans` (struct)
- `Ory.Path.Admin.Clients.Item.Secrets` (struct)
- `Ory.Path.Admin.Clients.Item.Secrets.Rotate` (struct)
- `Ory.Path.Admin.Courier` (struct)
- `Ory.Path.Admin.Courier.Messages` (struct)
- `Ory.Path.Admin.Courier.Messages.Item` (struct)
- `Ory.Path.Admin.Identities` (struct)
- `Ory.Path.Admin.Identities.By` (struct)
- `Ory.Path.Admin.Identities.By.External` (struct)
- `Ory.Path.Admin.Identities.By.ExternalId` (struct)
- `Ory.Path.Admin.Identities.Item` (struct)
- `Ory.Path.Admin.Identities.Item.Credential` (struct)
- `Ory.Path.Admin.Identities.Item.Credentials` (struct)
- `Ory.Path.Admin.Identities.Item.Sessions` (struct)
- `Ory.Path.Admin.Key` (struct)
- `Ory.Path.Admin.Keys` (struct)
- `Ory.Path.Admin.KeysStep` (struct)
- `Ory.Path.Admin.Oauth2` (struct)
- `Ory.Path.Admin.Oauth2.Auth` (struct)
- `Ory.Path.Admin.Oauth2.Auth.Requests` (struct)
- `Ory.Path.Admin.Oauth2.Auth.Requests.Consent` (struct)
- `Ory.Path.Admin.Oauth2.Auth.Requests.Consent.Accept` (struct)
- `Ory.Path.Admin.Oauth2.Auth.Requests.Consent.Reject` (struct)
- `Ory.Path.Admin.Oauth2.Auth.Requests.Device` (struct)
- `Ory.Path.Admin.Oauth2.Auth.Requests.Device.Accept` (struct)
- `Ory.Path.Admin.Oauth2.Auth.Requests.Login` (struct)
- `Ory.Path.Admin.Oauth2.Auth.Requests.Login.Accept` (struct)
- `Ory.Path.Admin.Oauth2.Auth.Requests.Login.Reject` (struct)
- `Ory.Path.Admin.Oauth2.Auth.Requests.Logout` (struct)
- `Ory.Path.Admin.Oauth2.Auth.Requests.Logout.Accept` (struct)
- `Ory.Path.Admin.Oauth2.Auth.Requests.Logout.Reject` (struct)
- `Ory.Path.Admin.Oauth2.Auth.Sessions` (struct)
- `Ory.Path.Admin.Oauth2.Auth.Sessions.Consent` (struct)
- `Ory.Path.Admin.Oauth2.Auth.Sessions.Login` (struct)
- `Ory.Path.Admin.Oauth2.Introspect` (struct)
- `Ory.Path.Admin.Oauth2.Tokens` (struct)
- `Ory.Path.Admin.Recovery` (struct)
- `Ory.Path.Admin.Recovery.Code` (struct)
- `Ory.Path.Admin.Recovery.Link` (struct)
- `Ory.Path.Admin.RelationTuples` (struct)
- `Ory.Path.Admin.Sessions` (struct)
- `Ory.Path.Admin.Sessions.Item` (struct)
- `Ory.Path.Admin.Sessions.Item.Extend` (struct)
- `Ory.Path.Admin.TestLoginFlows` (struct)
- `Ory.Path.Admin.Trust` (struct)
- `Ory.Path.Admin.Trust.Grants` (struct)
- `Ory.Path.Admin.Trust.Grants.JwtBearer` (struct)
- `Ory.Path.Admin.Trust.Grants.JwtBearer.Issuers` (struct)
- `Ory.Path.Admin.Trust.Grants.JwtBearer.Issuers.Item` (struct)
- `Ory.Path.Credentials` (struct)
- `Ory.Path.Elements` (struct)
- `Ory.Path.Elements.Configuration` (struct)
- `Ory.Path.Namespaces` (struct)
- `Ory.Path.Oauth2` (struct)
- `Ory.Path.Oauth2.Auth` (struct)
- `Ory.Path.Oauth2.Device` (struct)
- `Ory.Path.Oauth2.Device.Auth` (struct)
- `Ory.Path.Oauth2.Device.Verify` (struct)
- `Ory.Path.Oauth2.Register` (struct)
- `Ory.Path.Oauth2.Register.Item` (struct)
- `Ory.Path.Oauth2.Revoke` (struct)
- `Ory.Path.Oauth2.Sessions` (struct)
- `Ory.Path.Oauth2.Sessions.Logout` (struct)
- `Ory.Path.Oauth2.Token` (struct)
- `Ory.Path.Opl` (struct)
- `Ory.Path.Opl.Syntax` (struct)
- `Ory.Path.Opl.Syntax.Check` (struct)
- `Ory.Path.Projects` (struct)
- `Ory.Path.Projects.Item` (struct)
- `Ory.Path.Projects.Item.EventStream` (struct)
- `Ory.Path.Projects.Item.Eventstreams` (struct)
- `Ory.Path.Projects.Item.Opl` (struct)
- `Ory.Path.Projects.Item.Opl.Validate` (struct)
- `Ory.Path.Projects.Item.Organization` (struct)
- `Ory.Path.Projects.Item.Organization.OnboardingPortalLink` (struct)
- `Ory.Path.Projects.Item.Organization.OnboardingPortalLinks` (struct)
- `Ory.Path.Projects.Item.Organizations` (struct)
- `Ory.Path.Projects.Item.Revision` (struct)
- `Ory.Path.Projects.Item.RevisionStep` (struct)
- `Ory.Path.Projects.ItemStep` (struct)
- `Ory.Path.Projects.ItemStep.Member` (struct)
- `Ory.Path.Projects.ItemStep.Members` (struct)
- `Ory.Path.Projects.ItemStep.Token` (struct)
- `Ory.Path.Projects.ItemStep.Tokens` (struct)
- `Ory.Path.RelationTuples` (struct)
- `Ory.Path.RelationTuples.Batch` (struct)
- `Ory.Path.RelationTuples.Batch.Check` (struct)
- `Ory.Path.RelationTuples.Check` (struct)
- `Ory.Path.RelationTuples.Check.Openapi` (struct)
- `Ory.Path.RelationTuples.Expand` (struct)
- `Ory.Path.Schemas` (struct)
- `Ory.Path.Schemas.Item` (struct)
- `Ory.Path.SelfService` (struct)
- `Ory.Path.SelfService.Errors` (struct)
- `Ory.Path.SelfService.FedCm` (struct)
- `Ory.Path.SelfService.FedCm.Parameters` (struct)
- `Ory.Path.SelfService.FedCm.Token` (struct)
- `Ory.Path.SelfService.Login` (struct)
- `Ory.Path.SelfService.Login.Api` (struct)
- `Ory.Path.SelfService.Login.Browser` (struct)
- `Ory.Path.SelfService.Login.Flows` (struct)
- `Ory.Path.SelfService.Login.Test` (struct)
- `Ory.Path.SelfService.Logout` (struct)
- `Ory.Path.SelfService.Logout.Api` (struct)
- `Ory.Path.SelfService.Logout.Browser` (struct)
- `Ory.Path.SelfService.Methods` (struct)
- `Ory.Path.SelfService.Methods.Saml` (struct)
- `Ory.Path.SelfService.Methods.Saml.Acs` (struct)
- `Ory.Path.SelfService.Methods.Saml.Acs.Item` (struct)
- `Ory.Path.SelfService.Methods.Saml.AuthnRequest` (struct)
- `Ory.Path.SelfService.Methods.Saml.IdpInitiated` (struct)
- `Ory.Path.SelfService.Methods.Saml.IdpInitiated.Item` (struct)
- `Ory.Path.SelfService.Methods.Saml.Init` (struct)
- `Ory.Path.SelfService.Methods.Saml.Init.Item` (struct)
- `Ory.Path.SelfService.Methods.Saml.Metadata` (struct)
- `Ory.Path.SelfService.Methods.Saml.Metadata.Item` (struct)
- `Ory.Path.SelfService.Recovery` (struct)
- `Ory.Path.SelfService.Recovery.Api` (struct)
- `Ory.Path.SelfService.Recovery.Browser` (struct)
- `Ory.Path.SelfService.Recovery.Flows` (struct)
- `Ory.Path.SelfService.Registration` (struct)
- `Ory.Path.SelfService.Registration.Api` (struct)
- `Ory.Path.SelfService.Registration.Browser` (struct)
- `Ory.Path.SelfService.Registration.Flows` (struct)
- `Ory.Path.SelfService.Settings` (struct)
- `Ory.Path.SelfService.Settings.Api` (struct)
- `Ory.Path.SelfService.Settings.Browser` (struct)
- `Ory.Path.SelfService.Settings.Flows` (struct)
- `Ory.Path.SelfService.Verification` (struct)
- `Ory.Path.SelfService.Verification.Api` (struct)
- `Ory.Path.SelfService.Verification.Browser` (struct)
- `Ory.Path.SelfService.Verification.Flows` (struct)
- `Ory.Path.Sessions` (struct)
- `Ory.Path.Sessions.Item` (struct)
- `Ory.Path.Sessions.TokenExchange` (struct)
- `Ory.Path.Sessions.Whoami` (struct)
- `Ory.Path.Userinfo` (struct)
- `Ory.Path.V2alpha1` (struct)
- `Ory.Path.V2alpha1.Admin` (struct)
- `Ory.Path.V2alpha1.Admin.ApiKeys` (struct)
- `Ory.Path.V2alpha1.Admin.ImportedApiKeys` (struct)
- `Ory.Path.V2alpha1.Admin.ImportedApiKeys.Item` (struct)
- `Ory.Path.V2alpha1.Admin.IssuedApiKeys` (struct)
- `Ory.Path.V2alpha1.Admin.IssuedApiKeys.Item` (struct)
- `Ory.Path.V2alpha1.ApiKeys` (struct)
- `Ory.Path.V2alpha1.DerivedKeys` (struct)
- `Ory.Path.V2alpha1.DerivedKeys.JwksJson` (struct)
- `Ory.Path.Version` (struct)
- `Ory.Path.WellKnown` (struct)
- `Ory.Path.WellKnown.ChangePassword` (struct)
- `Ory.Path.WellKnown.JwksJson` (struct)
- `Ory.Path.WellKnown.OpenidConfiguration` (struct)
- `Ory.Path.WellKnown.Webauthn` (struct)
- `Ory.Path.WellKnown.WebauthnJs` (struct)
- `Ory.Path.Workspace` (struct)
- `Ory.Path.Workspace.Projects` (struct)
- `Ory.Path.Workspace.Token` (struct)
- `Ory.Path.Workspace.Tokens` (struct)
- `Ory.Path.Workspaces` (struct)
- `Ory.Project.Slug` (struct)
- `Ory.Workspace.Key` (struct)
- `OryContracts` (enum)
- `OryContracts.API` (struct)
- `OryContracts.API.Admin` (typealias)
- `OryContracts.API.Credentials` (typealias)
- `OryContracts.API.Elements` (typealias)
- `OryContracts.API.Interface` (protocol)
- `OryContracts.API.Namespaces` (typealias)
- `OryContracts.API.Oauth2` (typealias)
- `OryContracts.API.Opl` (typealias)
- `OryContracts.API.Projects` (typealias)
- `OryContracts.API.RelationTuples` (typealias)
- `OryContracts.API.Schemas` (typealias)
- `OryContracts.API.SelfService` (typealias)
- `OryContracts.API.Sessions` (typealias)
- `OryContracts.API.Userinfo` (typealias)
- `OryContracts.API.V2alpha1` (typealias)
- `OryContracts.API.Version` (typealias)
- `OryContracts.API.WellKnown` (typealias)
- `OryContracts.API.Workspaces` (typealias)

### Ory_HTTP_Client

- `OryContracts.API.Call` (typealias)
- `OryContracts.API.Coproduct` (enum)
- `OryContracts.API.Coproduct.Cases` (struct)
- `OryContracts.API.Coproduct.Eliminator` (struct)
- `OryContracts.API.Coproduct.Embedding` (typealias)
- `OryContracts.API.Coproduct.Folds` (struct)
- `OryContracts.API.Coproduct.Owner` (typealias)
- `OryContracts.API.Coproduct.Prisms` (struct)
- `OryContracts.API.Embedding` (struct)
- `OryContracts.API.Model` (protocol)
- `OryContracts.API.Structure` (enum)
- `OryContracts.API.Structure.Members` (typealias)
- `OryContracts.API.Structure.Operations` (typealias)
- `OryContracts.API.Structure.Owner` (typealias)
- `OryContracts.API.Structure.admin` (enum)
- `OryContracts.API.Structure.admin.Owner` (typealias)
- `OryContracts.API.Structure.admin.Value` (typealias)
- `OryContracts.API.Structure.credentials` (enum)
- `OryContracts.API.Structure.credentials.Owner` (typealias)
- `OryContracts.API.Structure.credentials.Value` (typealias)
- `OryContracts.API.Structure.elements` (enum)
- `OryContracts.API.Structure.elements.Owner` (typealias)
- `OryContracts.API.Structure.elements.Value` (typealias)
- `OryContracts.API.Structure.namespaces` (enum)
- `OryContracts.API.Structure.namespaces.Owner` (typealias)
- `OryContracts.API.Structure.namespaces.Value` (typealias)
- `OryContracts.API.Structure.oauth2` (enum)
- `OryContracts.API.Structure.oauth2.Owner` (typealias)
- `OryContracts.API.Structure.oauth2.Value` (typealias)
- `OryContracts.API.Structure.opl` (enum)
- `OryContracts.API.Structure.opl.Owner` (typealias)
- `OryContracts.API.Structure.opl.Value` (typealias)
- `OryContracts.API.Structure.projects` (enum)
- `OryContracts.API.Structure.projects.Owner` (typealias)
- `OryContracts.API.Structure.projects.Value` (typealias)
- `OryContracts.API.Structure.relationTuples` (enum)
- `OryContracts.API.Structure.relationTuples.Owner` (typealias)
- `OryContracts.API.Structure.relationTuples.Value` (typealias)
- `OryContracts.API.Structure.schemas` (enum)
- `OryContracts.API.Structure.schemas.Owner` (typealias)
- `OryContracts.API.Structure.schemas.Value` (typealias)
- `OryContracts.API.Structure.selfService` (enum)
- `OryContracts.API.Structure.selfService.Owner` (typealias)
- `OryContracts.API.Structure.selfService.Value` (typealias)
- `OryContracts.API.Structure.sessions` (enum)
- `OryContracts.API.Structure.sessions.Owner` (typealias)
- `OryContracts.API.Structure.sessions.Value` (typealias)
- `OryContracts.API.Structure.userinfo` (enum)
- `OryContracts.API.Structure.userinfo.Owner` (typealias)
- `OryContracts.API.Structure.userinfo.Value` (typealias)
- `OryContracts.API.Structure.v2alpha1` (enum)
- `OryContracts.API.Structure.v2alpha1.Owner` (typealias)
- `OryContracts.API.Structure.v2alpha1.Value` (typealias)
- `OryContracts.API.Structure.version` (enum)
- `OryContracts.API.Structure.version.Owner` (typealias)
- `OryContracts.API.Structure.version.Value` (typealias)
- `OryContracts.API.Structure.wellKnown` (enum)
- `OryContracts.API.Structure.wellKnown.Owner` (typealias)
- `OryContracts.API.Structure.wellKnown.Value` (typealias)
- `OryContracts.API.Structure.workspaces` (enum)
- `OryContracts.API.Structure.workspaces.Owner` (typealias)
- `OryContracts.API.Structure.workspaces.Value` (typealias)

## Operations

### `OryContracts1.Admin.Clients`

- `list(_:)`: `GET /admin/clients`
- `create(_:)`: `POST /admin/clients`
- `get(id:_:)`: `GET /admin/clients/{id}`
- `replace(id:_:_:)`: `PUT /admin/clients/{id}`
- `update(id:_:_:)`: `PATCH /admin/clients/{id}`
- `delete(id:_:)`: `DELETE /admin/clients/{id}`

### `OryContracts1.Admin.Clients.Lifespans`

- `replace(id:_:_:)`: `PUT /admin/clients/{id}/lifespans`

### `OryContracts1.Admin.Clients.Secrets.Rotate`

- `create(id:_:_:)`: `POST /admin/clients/{id}/secrets/rotate`
- `delete(id:_:)`: `DELETE /admin/clients/{id}/secrets/rotate`

### `OryContracts1.Admin.Courier.Messages`

- `list(_:)`: `GET /admin/courier/messages`
- `get(id:)`: `GET /admin/courier/messages/{id}`

### `OryContracts1.Admin.Identities`

- `list(_:)`: `GET /admin/identities`
- `create(_:)`: `POST /admin/identities`
- `update(_:)`: `PATCH /admin/identities`
- `get(id:_:)`: `GET /admin/identities/{id}`
- `replace(id:_:)`: `PUT /admin/identities/{id}`
- `update(id:_:)`: `PATCH /admin/identities/{id}`
- `delete(id:)`: `DELETE /admin/identities/{id}`

### `OryContracts1.Admin.Identities.By.External`

- `get(externalId:_:)`: `GET /admin/identities/by/external/{externalId}`

### `OryContracts1.Admin.Identities.Credentials`

- `delete(id:type:_:)`: `DELETE /admin/identities/{id}/credentials/{type}`

### `OryContracts1.Admin.Identities.Sessions`

- `list(id:_:)`: `GET /admin/identities/{id}/sessions`
- `delete(id:)`: `DELETE /admin/identities/{id}/sessions`

### `OryContracts1.Admin.Keys`

- `get(set:)`: `GET /admin/keys/{set}`
- `create(set:_:)`: `POST /admin/keys/{set}`
- `replace(set:_:)`: `PUT /admin/keys/{set}`
- `delete(set:)`: `DELETE /admin/keys/{set}`
- `get(set:kid:)`: `GET /admin/keys/{set}/{kid}`
- `replace(set:kid:_:)`: `PUT /admin/keys/{set}/{kid}`
- `delete(set:kid:)`: `DELETE /admin/keys/{set}/{kid}`

### `OryContracts1.Admin.Oauth2.Auth.Requests.Consent`

- `get(_:)`: `GET /admin/oauth2/auth/requests/consent`

### `OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Accept`

- `replace(_:_:)`: `PUT /admin/oauth2/auth/requests/consent/accept`

### `OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Reject`

- `replace(_:_:)`: `PUT /admin/oauth2/auth/requests/consent/reject`

### `OryContracts1.Admin.Oauth2.Auth.Requests.Device.Accept`

- `replace(_:_:)`: `PUT /admin/oauth2/auth/requests/device/accept`

### `OryContracts1.Admin.Oauth2.Auth.Requests.Login`

- `get(_:)`: `GET /admin/oauth2/auth/requests/login`

### `OryContracts1.Admin.Oauth2.Auth.Requests.Login.Accept`

- `replace(_:_:)`: `PUT /admin/oauth2/auth/requests/login/accept`

### `OryContracts1.Admin.Oauth2.Auth.Requests.Login.Reject`

- `replace(_:_:)`: `PUT /admin/oauth2/auth/requests/login/reject`

### `OryContracts1.Admin.Oauth2.Auth.Requests.Logout`

- `get(_:)`: `GET /admin/oauth2/auth/requests/logout`

### `OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Accept`

- `replace(_:)`: `PUT /admin/oauth2/auth/requests/logout/accept`

### `OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Reject`

- `replace(_:)`: `PUT /admin/oauth2/auth/requests/logout/reject`

### `OryContracts1.Admin.Oauth2.Auth.Sessions.Consent`

- `list(_:)`: `GET /admin/oauth2/auth/sessions/consent`
- `delete(_:)`: `DELETE /admin/oauth2/auth/sessions/consent`

### `OryContracts1.Admin.Oauth2.Auth.Sessions.Login`

- `delete(_:)`: `DELETE /admin/oauth2/auth/sessions/login`

### `OryContracts1.Admin.Oauth2.Introspect`

- `create(_:)`: `POST /admin/oauth2/introspect`

### `OryContracts1.Admin.Oauth2.Tokens`

- `delete(_:)`: `DELETE /admin/oauth2/tokens`

### `OryContracts1.Admin.Recovery.Code`

- `create(_:)`: `POST /admin/recovery/code`

### `OryContracts1.Admin.Recovery.Link`

- `create(_:_:)`: `POST /admin/recovery/link`

### `OryContracts1.Admin.RelationTuples`

- `create(_:)`: `PUT /admin/relation-tuples`
- `update(_:)`: `PATCH /admin/relation-tuples`
- `delete(_:)`: `DELETE /admin/relation-tuples`

### `OryContracts1.Admin.Sessions`

- `list(_:)`: `GET /admin/sessions`
- `manage(_:)`: `POST /admin/sessions`
- `get(id:_:)`: `GET /admin/sessions/{id}`
- `delete(id:)`: `DELETE /admin/sessions/{id}`

### `OryContracts1.Admin.Sessions.Extend`

- `update(id:)`: `PATCH /admin/sessions/{id}/extend`

### `OryContracts1.Admin.TestLoginFlows`

- `create(_:)`: `POST /admin/test-login-flows`

### `OryContracts1.Admin.Trust.Grants.JwtBearer.Issuers`

- `list(_:)`: `GET /admin/trust/grants/jwt-bearer/issuers`
- `create(_:)`: `POST /admin/trust/grants/jwt-bearer/issuers`
- `get(id:)`: `GET /admin/trust/grants/jwt-bearer/issuers/{id}`
- `delete(id:)`: `DELETE /admin/trust/grants/jwt-bearer/issuers/{id}`

### `OryContracts1.Credentials`

- `create(_:)`: `POST /credentials`

### `OryContracts1.Elements.Configuration`

- `get()`: `GET /elements/configuration`

### `OryContracts1.Namespaces`

- `list()`: `GET /namespaces`

### `OryContracts1.Oauth2.Auth`

- `get(_:)`: `GET /oauth2/auth`

### `OryContracts1.Oauth2.Device.Auth`

- `create(_:)`: `POST /oauth2/device/auth`

### `OryContracts1.Oauth2.Device.Verify`

- `get(_:)`: `GET /oauth2/device/verify`

### `OryContracts1.Oauth2.Register`

- `create(_:)`: `POST /oauth2/register`
- `get(id:)`: `GET /oauth2/register/{id}`
- `replace(id:_:)`: `PUT /oauth2/register/{id}`
- `delete(id:)`: `DELETE /oauth2/register/{id}`

### `OryContracts1.Oauth2.Revoke`

- `create(_:)`: `POST /oauth2/revoke`

### `OryContracts1.Oauth2.Sessions.Logout`

- `get(_:)`: `GET /oauth2/sessions/logout`

### `OryContracts1.Oauth2.Token`

- `create(_:_:)`: `POST /oauth2/token`

### `OryContracts1.Opl.Syntax.Check`

- `create(_:)`: `POST /opl/syntax/check`

### `OryContracts1.WellKnown.ChangePassword`

- `get()`: `GET /.well-known/change-password`

### `OryContracts1.WellKnown.JwksJson`

- `get()`: `GET /.well-known/jwks.json`

### `OryContracts1.WellKnown.OpenidConfiguration`

- `get()`: `GET /.well-known/openid-configuration`

### `OryContracts1.WellKnown.Webauthn`

- `get()`: `GET /.well-known/webauthn`

### `OryContracts1.WellKnown.WebauthnJs`

- `get()`: `GET /.well-known/ory/webauthn.js`

### `OryContracts2.Projects`

- `list()`: `GET https://api.console.ory.com/projects`
- `create(_:)`: `POST https://api.console.ory.com/projects`
- `get(projectId:)`: `GET https://api.console.ory.com/projects/{projectId}`
- `replace(projectId:_:)`: `PUT https://api.console.ory.com/projects/{projectId}`
- `update(projectId:_:)`: `PATCH https://api.console.ory.com/projects/{projectId}`
- `delete(projectId:)`: `DELETE https://api.console.ory.com/projects/{projectId}`

### `OryContracts2.Projects.Eventstreams`

- `list(projectId:)`: `GET https://api.console.ory.com/projects/{projectId}/eventstreams`
- `create(projectId:_:)`: `POST https://api.console.ory.com/projects/{projectId}/eventstreams`
- `replace(projectId:eventStreamId:_:)`: `PUT https://api.console.ory.com/projects/{projectId}/eventstreams/{eventStreamId}`
- `delete(projectId:eventStreamId:)`: `DELETE https://api.console.ory.com/projects/{projectId}/eventstreams/{eventStreamId}`

### `OryContracts2.Projects.Members`

- `list(project:)`: `GET https://api.console.ory.com/projects/{project}/members`
- `delete(project:member:)`: `DELETE https://api.console.ory.com/projects/{project}/members/{member}`

### `OryContracts2.Projects.Opl.Validate`

- `create(projectId:_:)`: `POST https://api.console.ory.com/projects/{projectId}/opl/validate`

### `OryContracts2.Projects.Organizations`

- `list(projectId:_:)`: `GET https://api.console.ory.com/projects/{projectId}/organizations`
- `create(projectId:_:)`: `POST https://api.console.ory.com/projects/{projectId}/organizations`
- `get(projectId:organizationId:)`: `GET https://api.console.ory.com/projects/{projectId}/organizations/{organizationId}`
- `replace(projectId:organizationId:_:)`: `PUT https://api.console.ory.com/projects/{projectId}/organizations/{organizationId}`
- `delete(projectId:organizationId:)`: `DELETE https://api.console.ory.com/projects/{projectId}/organizations/{organizationId}`

### `OryContracts2.Projects.Organizations.OnboardingPortalLinks`

- `list(projectId:organizationId:)`: `GET https://api.console.ory.com/projects/{projectId}/organizations/{organizationId}/onboarding-portal-links`
- `create(projectId:organizationId:_:)`: `POST https://api.console.ory.com/projects/{projectId}/organizations/{organizationId}/onboarding-portal-links`
- `update(projectId:organizationId:onboardingPortalLinkId:_:)`: `POST https://api.console.ory.com/projects/{projectId}/organizations/{organizationId}/onboarding-portal-links/{onboardingPortalLinkId}`
- `delete(projectId:organizationId:onboardingPortalLinkId:)`: `DELETE https://api.console.ory.com/projects/{projectId}/organizations/{organizationId}/onboarding-portal-links/{onboardingPortalLinkId}`

### `OryContracts2.Projects.Revision`

- `update(projectId:revisionId:_:)`: `PATCH https://api.console.ory.com/projects/{projectId}/revision/{revisionId}`

### `OryContracts2.Projects.Tokens`

- `list(project:)`: `GET https://api.console.ory.com/projects/{project}/tokens`
- `create(project:_:)`: `POST https://api.console.ory.com/projects/{project}/tokens`
- `delete(project:tokenId:)`: `DELETE https://api.console.ory.com/projects/{project}/tokens/{tokenId}`

### `OryContracts2.RelationTuples`

- `list(_:)`: `GET /relation-tuples`

### `OryContracts2.RelationTuples.Batch.Check`

- `create(_:_:)`: `POST /relation-tuples/batch/check`

### `OryContracts2.RelationTuples.Check`

- `get(_:)`: `GET /relation-tuples/check`
- `create(_:_:)`: `POST /relation-tuples/check`

### `OryContracts2.RelationTuples.Check.Openapi`

- `get(_:)`: `GET /relation-tuples/check/openapi`
- `create(_:_:)`: `POST /relation-tuples/check/openapi`

### `OryContracts2.RelationTuples.Expand`

- `get(_:)`: `GET /relation-tuples/expand`

### `OryContracts2.Schemas`

- `list(_:)`: `GET /schemas`
- `get(id:)`: `GET /schemas/{id}`

### `OryContracts2.SelfService.Errors`

- `get(_:)`: `GET /self-service/errors`

### `OryContracts2.SelfService.FedCm.Parameters`

- `get()`: `GET /self-service/fed-cm/parameters`

### `OryContracts2.SelfService.FedCm.Token`

- `update(_:)`: `POST /self-service/fed-cm/token`

### `OryContracts2.SelfService.Login`

- `update(_:_:_:)`: `POST /self-service/login`

### `OryContracts2.SelfService.Login.Api`

- `get(_:_:)`: `GET /self-service/login/api`

### `OryContracts2.SelfService.Login.Browser`

- `get(_:_:)`: `GET /self-service/login/browser`

### `OryContracts2.SelfService.Login.Flows`

- `get(_:_:)`: `GET /self-service/login/flows`

### `OryContracts2.SelfService.Login.Test`

- `delete(_:_:)`: `DELETE /self-service/login/test`

### `OryContracts2.SelfService.Logout`

- `get(_:_:)`: `GET /self-service/logout`

### `OryContracts2.SelfService.Logout.Api`

- `delete(_:)`: `DELETE /self-service/logout/api`

### `OryContracts2.SelfService.Logout.Browser`

- `get(_:_:)`: `GET /self-service/logout/browser`

### `OryContracts2.SelfService.Methods.Saml.Acs`

- `create(provider:_:)`: `POST /self-service/methods/saml/acs/{provider}`

### `OryContracts2.SelfService.Methods.Saml.AuthnRequest`

- `get(_:)`: `GET /self-service/methods/saml/authn-request`

### `OryContracts2.SelfService.Methods.Saml.IdpInitiated`

- `get(provider:_:)`: `GET /self-service/methods/saml/idp-initiated/{provider}`

### `OryContracts2.SelfService.Methods.Saml.Init`

- `get(provider:_:)`: `GET /self-service/methods/saml/init/{provider}`
- `create(provider:_:)`: `POST /self-service/methods/saml/init/{provider}`

### `OryContracts2.SelfService.Methods.Saml.Metadata`

- `get()`: `GET /self-service/methods/saml/metadata`
- `get(provider:)`: `GET /self-service/methods/saml/metadata/{provider}`

### `OryContracts2.SelfService.Recovery`

- `update(_:_:_:)`: `POST /self-service/recovery`

### `OryContracts2.SelfService.Recovery.Api`

- `get()`: `GET /self-service/recovery/api`

### `OryContracts2.SelfService.Recovery.Browser`

- `get(_:)`: `GET /self-service/recovery/browser`

### `OryContracts2.SelfService.Recovery.Flows`

- `get(_:_:)`: `GET /self-service/recovery/flows`

### `OryContracts2.SelfService.Registration`

- `update(_:_:_:)`: `POST /self-service/registration`

### `OryContracts2.SelfService.Registration.Api`

- `get(_:)`: `GET /self-service/registration/api`

### `OryContracts2.SelfService.Registration.Browser`

- `get(_:)`: `GET /self-service/registration/browser`

### `OryContracts2.SelfService.Registration.Flows`

- `get(_:_:)`: `GET /self-service/registration/flows`

### `OryContracts2.SelfService.Settings`

- `update(_:_:_:)`: `POST /self-service/settings`

### `OryContracts2.SelfService.Settings.Api`

- `get(_:_:)`: `GET /self-service/settings/api`

### `OryContracts2.SelfService.Settings.Browser`

- `get(_:_:)`: `GET /self-service/settings/browser`

### `OryContracts2.SelfService.Settings.Flows`

- `get(_:_:)`: `GET /self-service/settings/flows`

### `OryContracts2.SelfService.Verification`

- `update(_:_:_:)`: `POST /self-service/verification`

### `OryContracts2.SelfService.Verification.Api`

- `get(_:)`: `GET /self-service/verification/api`

### `OryContracts2.SelfService.Verification.Browser`

- `get(_:)`: `GET /self-service/verification/browser`

### `OryContracts2.SelfService.Verification.Flows`

- `get(_:_:)`: `GET /self-service/verification/flows`

### `OryContracts2.Sessions`

- `list(_:_:)`: `GET /sessions`
- `delete(_:)`: `DELETE /sessions`
- `delete(id:_:)`: `DELETE /sessions/{id}`

### `OryContracts2.Sessions.TokenExchange`

- `get(_:)`: `GET /sessions/token-exchange`

### `OryContracts2.Sessions.Whoami`

- `get(_:_:)`: `GET /sessions/whoami`

### `OryContracts2.Userinfo`

- `get(_:)`: `GET /userinfo`

### `OryContracts2.V2alpha1.Admin.ApiKeys`

- `batchVerify(_:_:)`: `POST /v2alpha1/admin/apiKeys:batchVerify`
- `derive(_:)`: `POST /v2alpha1/admin/apiKeys:derive`
- `verify(_:_:)`: `POST /v2alpha1/admin/apiKeys:verify`

### `OryContracts2.V2alpha1.Admin.ImportedApiKeys`

- `revoke(keyId:_:)`: `POST /v2alpha1/admin/importedApiKeys/{keyId}:revoke`
- `list(_:)`: `GET /v2alpha1/admin/importedApiKeys`
- `create(_:)`: `POST /v2alpha1/admin/importedApiKeys`
- `get(keyId:)`: `GET /v2alpha1/admin/importedApiKeys/{keyId}`
- `update(keyId:_:_:)`: `PATCH /v2alpha1/admin/importedApiKeys/{keyId}`
- `delete(keyId:)`: `DELETE /v2alpha1/admin/importedApiKeys/{keyId}`
- `batchCreate(_:)`: `POST /v2alpha1/admin/importedApiKeys:batchCreate`

### `OryContracts2.V2alpha1.Admin.IssuedApiKeys`

- `revoke(keyId:_:)`: `POST /v2alpha1/admin/issuedApiKeys/{keyId}:revoke`
- `rotate(keyId:_:)`: `POST /v2alpha1/admin/issuedApiKeys/{keyId}:rotate`
- `list(_:)`: `GET /v2alpha1/admin/issuedApiKeys`
- `create(_:)`: `POST /v2alpha1/admin/issuedApiKeys`
- `get(keyId:)`: `GET /v2alpha1/admin/issuedApiKeys/{keyId}`
- `update(keyId:_:_:)`: `PATCH /v2alpha1/admin/issuedApiKeys/{keyId}`

### `OryContracts2.V2alpha1.ApiKeys`

- `selfRevoke(_:)`: `POST /v2alpha1/apiKeys:selfRevoke`

### `OryContracts2.V2alpha1.DerivedKeys.JwksJson`

- `get()`: `GET /v2alpha1/derivedKeys/jwks.json`

### `OryContracts3.Version`

- `get()`: `GET /version`

### `OryContracts3.Workspaces`

- `list(_:)`: `GET https://api.console.ory.com/workspaces`
- `create(_:)`: `POST https://api.console.ory.com/workspaces`
- `get(workspace:)`: `GET https://api.console.ory.com/workspaces/{workspace}`
- `replace(workspace:_:)`: `PUT https://api.console.ory.com/workspaces/{workspace}`

### `OryContracts3.Workspaces.Projects`

- `list(workspace:)`: `GET https://api.console.ory.com/workspaces/{workspace}/projects`

### `OryContracts3.Workspaces.Tokens`

- `list(workspace:)`: `GET https://api.console.ory.com/workspaces/{workspace}/tokens`
- `create(workspace:_:)`: `POST https://api.console.ory.com/workspaces/{workspace}/tokens`
- `delete(workspace:tokenId:)`: `DELETE https://api.console.ory.com/workspaces/{workspace}/tokens/{tokenId}`

## Laws

- `Ory.API.Laws.reads(_:)`

## Left out

- Verifying a session token or an ID token. `ory.admin.keys("...").get` and `ory.wellKnown.jwksJson.get` give the keys; checking a JSON Web Token with them is not in this package.
- What the servers answer and the description does not state: `/health`, `POST` on `/oauth2/auth`, `/oauth2/sessions/logout` and `/userinfo`, and the gRPC interfaces.
- The redirect of a self-service flow that also answers with a reply: send `Accept: application/json`, and Ory gives the reply.
- A typed error body. `Ory.Failure.refused` holds the reply's bytes, from which a flow with its messages, or the `redirect_browser_to` of a 422, is read with the coder of its type.
- `Authorization: Basic` for a client of OAuth 2.0: send `clientId` and `clientSecret` in the form (`client_secret_post`). A registration or access token goes on the client with `.bearer(_:)`.

## Notice

`Tests/Fixtures/openapi.json` is Ory's own description of the APIs of Ory Network, 180 operations, copied unchanged from [ory/sdk](https://github.com/ory/sdk/blob/aa3ade96444c72e6f6dba4d39496e1801261111c/spec/client/v1.22.106.json). It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Ory, which neither makes nor endorses it.

Calls under `/projects` and `/workspaces` go to Ory's console, `https://api.console.ory.com`, with a workspace API key: make that client with `Ory.client(at: Ory.console(), key: Ory.Workspace.Key(...), over:)`. Every other call goes to the project, `Ory.client(at: Ory.origin(of: "slug"), key:over:)`. `swift run --traits Generator "Ory Generator" generate --description Tests/Fixtures/openapi.json` writes the code again, and `coverage` in the place of `generate` lists what is missing.
