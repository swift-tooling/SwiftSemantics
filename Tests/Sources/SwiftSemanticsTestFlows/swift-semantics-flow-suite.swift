import TestFlows

enum SwiftSemanticsFlowSuite {
    static let suite = TestSuite(
        "swift-semantics",
        title: "SwiftSemantics flow tests",
        tests: fastFlows + compilerFlows
    )

    static let fastFlows: [Test] = [
        packageGraphFlow,
        packageRulesFlow,
        packageDependencyProofFlow,
        importInventoryFlow,
        structuralSemanticsFlow,
        semanticRuleFoundationFlow,
        authoredRulesFlow,
        authoredRuleProofFlow,
        sourceConventionRulesFlow,
        sourceConventionProofFlow,
        designConventionRulesFlow,
        designConventionProofFlow,
        architectureRulesFlow,
        architectureProofFlow,
        lintPresentationFlow,
        generatedRuleCatalogFlow,
        callGraphStructureFlow,
        callGraphDifferenceFlow,
        refactoringFlow,
        refactoringRenameFlow,
    ]

    static let compilerFlows: [Test] = [
        refactoringCompilerValidationFlow,
        refactoringPublicationPreparationFlow,
        refactoringPublicationExecutionFlow,
        sourceKitLSPSessionFlow,
        sourceKitLSPSemanticsFlow,
        sourceKitLSPAdvancedSemanticsFlow,
    ]
}
