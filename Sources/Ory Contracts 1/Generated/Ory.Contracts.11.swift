public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import Ory_Types

extension OryContracts1.Admin.Courier {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: OryContracts1.Admin.Courier.Messages.Request.ListQuery
            ) async throws(Ory.Failure) -> HTTP.Reply.Message<OryContracts1.Admin.Courier.Messages.Reply.ListHeaders, [Ory.Message]>
            func get(id: String) async throws(Ory.Failure) -> Ory.Message
        }
    }
}

extension OryContracts1.Admin.Courier.Messages: HTTP.Interface {}

extension OryContracts1.Admin.Courier.Messages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/courier/messages"
        HTTP.Query.form(OryContracts1.Admin.Courier.Messages.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OryContracts1.Admin.Courier.Messages.Reply.ListHeaders>, HTTP.Reply.JSON<[Ory.Message].Codec>>, Ory.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(OryContracts1.Admin.Courier.Messages.Reply.ListHeaders.self), HTTP.Reply.JSON([Ory.Message].coder)), or: Ory.Failure.refusal)
    }
}

extension OryContracts1.Admin.Courier.Messages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/courier/messages"
        \.id
    }
}

extension OryContracts1.Admin.Courier.Messages {
    public enum Request {}
}

extension OryContracts1.Admin.Courier.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var pageToken: String?
        public var status: OryContracts1.Admin.Courier.Messages.Request.ListQuery.Status?
        public var recipient: String?

        public init(pageSize: Int64? = nil, pageToken: String? = nil, status: OryContracts1.Admin.Courier.Messages.Request.ListQuery.Status? = nil, recipient: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.status = status
            self.recipient = recipient
        }
    }
}

extension OryContracts1.Admin.Courier.Messages {
    public enum Reply {}
}

extension OryContracts1.Admin.Courier.Messages.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: String?

        public init(link: String? = nil) {
            self.link = link
        }
    }
}

extension OryContracts1.Admin.Courier.Messages.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension OryContracts1.Admin.Courier.Messages.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queued
        case sent
        case processing
        case abandoned
    }
}

extension OryContracts1.Admin.Courier.Messages.Reply.ListHeaders {
    public static var names: [String] { ["link"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts1.Admin.Courier.Messages.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var link: String?

        public init(link: String? = nil) {
            self.link = link
        }
    }
}
