import std/unittest
import freight_ai_readiness

suite "Freight AI Readiness & ROI Tests":
  test "evaluates all four readiness tiers accurately":
    let foundation = evaluateReadiness(ReadinessPillars(
      segment: fsMotorCarrier,
      dataAndTmsHygiene: 6,
      ediAndDocumentFlow: 8,
      governanceAndHumanGates: 5,
      workflowStandardization: 9,
      changeManagementAndRoi: 7
    ))
    check foundation.totalScore == 35
    check foundation.tier == rtFoundationFirst
    check foundation.weakestPillar == "governance_and_human_gates"

    let pilot = evaluateReadiness(ReadinessPillars(
      segment: fsFreightBroker,
      dataAndTmsHygiene: 12,
      ediAndDocumentFlow: 10,
      governanceAndHumanGates: 11,
      workflowStandardization: 12,
      changeManagementAndRoi: 13
    ))
    check pilot.totalScore == 58
    check pilot.tier == rtPilotReady
    check pilot.weakestPillar == "edi_and_document_flow"

    let scale = evaluateReadiness(ReadinessPillars(
      segment: fs3PL,
      dataAndTmsHygiene: 16,
      ediAndDocumentFlow: 15,
      governanceAndHumanGates: 17,
      workflowStandardization: 14,
      changeManagementAndRoi: 16
    ))
    check scale.totalScore == 78
    check scale.tier == rtOperationalScale

    let frontier = evaluateReadiness(ReadinessPillars(
      segment: fsReeferColdChain,
      dataAndTmsHygiene: 18,
      ediAndDocumentFlow: 18,
      governanceAndHumanGates: 19,
      workflowStandardization: 17,
      changeManagementAndRoi: 18
    ))
    check frontier.totalScore == 90
    check frontier.tier == rtFrontierEnterprise
    check frontier.actionItems.len > 0

  test "rejects out-of-range pillar scores":
    expect(ValueError):
      discard evaluateReadiness(ReadinessPillars(
        segment: fsMotorCarrier,
        dataAndTmsHygiene: 21,
        ediAndDocumentFlow: 10,
        governanceAndHumanGates: 10,
        workflowStandardization: 10,
        changeManagementAndRoi: 10
      ))

  test "calculates exact motor carrier default ROI":
    let res = calculateRoi(defaultProfile(fsMotorCarrier))
    check res.annualLoads == 14400
    check res.annualDispatchHoursSaved == 1950.0
    check res.annualDispatchLaborSavingsUsd == 76050.0
    check res.annualDetentionRecoveryLiftUsd == 83116.8
    check res.totalAnnualGrossBenefitUsd == 159166.8
    check res.netAnnualSteadyStateUsd == 133166.8
    check res.paybackMonths > 0.0 and res.paybackMonths < 6.0

  test "all seven freight segments yield positive steady-state ROI":
    for seg in FreightSegment:
      let res = calculateRoi(defaultProfile(seg))
      check res.segment == seg
      check res.netAnnualSteadyStateUsd > 0.0
      check res.threeYearNetValueUsd > 0.0

  test "rejects invalid ROI rates":
    var bad = defaultProfile(fsFreightBroker)
    bad.checkCallAutomationRate = 1.25
    expect(ValueError):
      discard calculateRoi(bad)
