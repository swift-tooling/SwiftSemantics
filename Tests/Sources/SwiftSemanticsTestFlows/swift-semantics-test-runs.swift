import TestFlows

public enum SwiftSemanticsTestRuns {
    public static func all() async {
        await TestFlowCLI.run(SwiftSemanticsFlowSuite.suite)
    }

    public static func fast() async {
        await TestFlowCLI.run(SwiftSemanticsFastSuite.suite)
    }

    public static func compiler() async {
        await TestFlowCLI.run(SwiftSemanticsCompilerSuite.suite)
    }

    public static func rename() async {
        await TestFlowCLI.run(SwiftSemanticsRenameSuite.suite)
    }

    public static func validate() async {
        await TestFlowCLI.run(SwiftSemanticsValidationSuite.suite)
    }

    public static func prepare() async {
        await TestFlowCLI.run(SwiftSemanticsPreparationSuite.suite)
    }

    public static func publish() async {
        await TestFlowCLI.run(SwiftSemanticsPublicationSuite.suite)
    }
}

private enum SwiftSemanticsFastSuite {
    static let suite = TestSuite(
        "swift-semantics-fast",
        title: "SwiftSemantics fast flow tests",
        tests: SwiftSemanticsFlowSuite.fastFlows
    )
}

private enum SwiftSemanticsCompilerSuite {
    static let suite = TestSuite(
        "swift-semantics-compiler",
        title: "SwiftSemantics compiler flow tests",
        tests: SwiftSemanticsFlowSuite.compilerFlows
    )
}

private enum SwiftSemanticsRenameSuite {
    static let suite = TestSuite("swift-semantics-rename", title: "SwiftSemantics rename integration flow", tests: [
        SwiftSemanticsFlowSuite.refactoringRenameFlow,
        SwiftSemanticsFlowSuite.sourceKitLSPSemanticsFlow,
    ])
}

private enum SwiftSemanticsValidationSuite {
    static let suite = TestSuite("swift-semantics-validation", title: "SwiftSemantics compiler validation flow", tests: [
        SwiftSemanticsFlowSuite.refactoringCompilerValidationFlow,
    ])
}

private enum SwiftSemanticsPreparationSuite {
    static let suite = TestSuite("swift-semantics-preparation", title: "SwiftSemantics publication preparation flow", tests: [
        SwiftSemanticsFlowSuite.refactoringPublicationPreparationFlow,
    ])
}

private enum SwiftSemanticsPublicationSuite {
    static let suite = TestSuite("swift-semantics-publication", title: "SwiftSemantics coordinated publication flow", tests: [
        SwiftSemanticsFlowSuite.refactoringPublicationExecutionFlow,
    ])
}
