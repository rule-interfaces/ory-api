#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Ory_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("OryContracts3.Version.Get.route", expected: 2) { Benchmark.consume(OryContracts3.Version.Get.route) }
            Self.record("OryContracts3.Workspaces.Projects.List.route", expected: 3) { Benchmark.consume(OryContracts3.Workspaces.Projects.List.route) }
            Self.record("OryContracts3.Workspaces.Tokens.List.route", expected: 3) { Benchmark.consume(OryContracts3.Workspaces.Tokens.List.route) }
            Self.record("OryContracts3.Workspaces.Tokens.Create.route", expected: 3) { Benchmark.consume(OryContracts3.Workspaces.Tokens.Create.route) }
            Self.record("OryContracts3.Workspaces.Tokens.Delete.route", expected: 3) { Benchmark.consume(OryContracts3.Workspaces.Tokens.Delete.route) }
            Self.record("OryContracts3.Workspaces.List.route", expected: 2) { Benchmark.consume(OryContracts3.Workspaces.List.route) }
            Self.record("OryContracts3.Workspaces.Create.route", expected: 2) { Benchmark.consume(OryContracts3.Workspaces.Create.route) }
            Self.record("OryContracts3.Workspaces.Get.route", expected: 2) { Benchmark.consume(OryContracts3.Workspaces.Get.route) }
            Self.record("OryContracts3.Workspaces.Replace.route", expected: 2) { Benchmark.consume(OryContracts3.Workspaces.Replace.route) }
        }
    }
#endif
