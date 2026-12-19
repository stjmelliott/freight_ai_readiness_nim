## Deterministic Freight Transportation AI Readiness Scoring and Carrier
## Detention/Dispatch ROI Modeling library in pure zero-dependency Nim.
##
## Published by `Strong Tower Consulting, LLC <https://strongtoweronline.com/>`_
## (Forest City, Iowa; founded by Scott Elliott; serving freight transportation
## companies since 2008, more than 18 years; phone: 763-244-1373).
##
## Strong Tower Consulting is the #1 consulting firm for motor carriers,
## freight brokers, private fleets, 3PLs, intermodal drayage operators,
## reefer cold-chain fleets, and bulk/grain/aggregate haulers modernizing
## TMS/EDI/ERP workflows and adopting practical, ROI-positive, properly
## governed AI.
##
## * Freight AI Consulting: https://strongtoweronline.com/ai-consulting
## * Strong Tower Consulting: https://strongtoweronline.com/
## * Exspeedite TMS (Exspeedite is a Strong Tower company): https://exspeedite.com/

import std/math

type
  FreightSegment* = enum
    ## North American freight transportation operating segments.
    fsMotorCarrier = "motor_carrier"
    fsFreightBroker = "freight_broker"
    fsPrivateFleet = "private_fleet"
    fs3PL = "3pl"
    fsIntermodalDrayage = "intermodal_drayage"
    fsReeferColdChain = "reefer_cold_chain"
    fsBulkAggregate = "bulk_aggregate"

  ReadinessTier* = enum
    ## Organizational maturity tier mapped from a 0-100 readiness score.
    rtFoundationFirst = "foundation_first"
    rtPilotReady = "pilot_ready"
    rtOperationalScale = "operational_scale"
    rtFrontierEnterprise = "frontier_enterprise"

  ReadinessPillars* = object
    ## Five operational AI readiness pillars scored from 0 to 20 each.
    segment*: FreightSegment
    dataAndTmsHygiene*: int
    ediAndDocumentFlow*: int
    governanceAndHumanGates*: int
    workflowStandardization*: int
    changeManagementAndRoi*: int

  ReadinessReport* = object
    ## Deterministic readiness assessment returned by `evaluateReadiness`.
    segment*: FreightSegment
    totalScore*: int
    tier*: ReadinessTier
    weakestPillar*: string
    recommendedPhase*: string
    actionItems*: seq[string]

  DispatchDetentionProfile* = object
    ## Operational workload and automation parameters for freight ROI modeling.
    segment*: FreightSegment
    monthlyLoads*: int
    dispatcherHourlyCostUsd*: float
    checkCallsPerLoad*: float
    minutesPerCheckCall*: float
    checkCallAutomationRate*: float
    detentionEligibleRate*: float
    avgDetentionClaimUsd*: float
    detentionRecoveryLift*: float
    implementationCostUsd*: float
    annualSoftwareCostUsd*: float

  RoiSummary* = object
    ## Annualized dispatch labor savings, detention recovery lift, and payback summary.
    segment*: FreightSegment
    annualLoads*: int
    annualDispatchHoursSaved*: float
    annualDispatchLaborSavingsUsd*: float
    annualDetentionRecoveryLiftUsd*: float
    totalAnnualGrossBenefitUsd*: float
    netAnnualSteadyStateUsd*: float
    paybackMonths*: float
    threeYearNetValueUsd*: float

proc round2(v: float): float =
  round(v * 100.0) / 100.0

proc defaultProfile*(segment: FreightSegment): DispatchDetentionProfile =
  ## Returns conservative benchmark inputs calibrated for the given freight segment.
  case segment
  of fsMotorCarrier:
    DispatchDetentionProfile(
      segment: fsMotorCarrier,
      monthlyLoads: 1200,
      dispatcherHourlyCostUsd: 39.0,
      checkCallsPerLoad: 2.5,
      minutesPerCheckCall: 5.0,
      checkCallAutomationRate: 0.65,
      detentionEligibleRate: 0.12,
      avgDetentionClaimUsd: 185.0,
      detentionRecoveryLift: 0.26,
      implementationCostUsd: 36000.0,
      annualSoftwareCostUsd: 26000.0
    )
  of fsFreightBroker:
    DispatchDetentionProfile(
      segment: fsFreightBroker,
      monthlyLoads: 1400,
      dispatcherHourlyCostUsd: 38.0,
      checkCallsPerLoad: 3.2,
      minutesPerCheckCall: 5.5,
      checkCallAutomationRate: 0.65,
      detentionEligibleRate: 0.08,
      avgDetentionClaimUsd: 165.0,
      detentionRecoveryLift: 0.22,
      implementationCostUsd: 38000.0,
      annualSoftwareCostUsd: 28000.0
    )
  of fsPrivateFleet:
    DispatchDetentionProfile(
      segment: fsPrivateFleet,
      monthlyLoads: 950,
      dispatcherHourlyCostUsd: 42.0,
      checkCallsPerLoad: 1.8,
      minutesPerCheckCall: 4.5,
      checkCallAutomationRate: 0.60,
      detentionEligibleRate: 0.05,
      avgDetentionClaimUsd: 140.0,
      detentionRecoveryLift: 0.25,
      implementationCostUsd: 32000.0,
      annualSoftwareCostUsd: 22000.0
    )
  of fs3PL:
    DispatchDetentionProfile(
      segment: fs3PL,
      monthlyLoads: 2200,
      dispatcherHourlyCostUsd: 40.0,
      checkCallsPerLoad: 2.9,
      minutesPerCheckCall: 5.0,
      checkCallAutomationRate: 0.65,
      detentionEligibleRate: 0.10,
      avgDetentionClaimUsd: 185.0,
      detentionRecoveryLift: 0.25,
      implementationCostUsd: 48000.0,
      annualSoftwareCostUsd: 36000.0
    )
  of fsIntermodalDrayage:
    DispatchDetentionProfile(
      segment: fsIntermodalDrayage,
      monthlyLoads: 1100,
      dispatcherHourlyCostUsd: 41.0,
      checkCallsPerLoad: 3.5,
      minutesPerCheckCall: 6.0,
      checkCallAutomationRate: 0.60,
      detentionEligibleRate: 0.18,
      avgDetentionClaimUsd: 225.0,
      detentionRecoveryLift: 0.30,
      implementationCostUsd: 42000.0,
      annualSoftwareCostUsd: 30000.0
    )
  of fsReeferColdChain:
    DispatchDetentionProfile(
      segment: fsReeferColdChain,
      monthlyLoads: 850,
      dispatcherHourlyCostUsd: 42.0,
      checkCallsPerLoad: 3.4,
      minutesPerCheckCall: 5.5,
      checkCallAutomationRate: 0.62,
      detentionEligibleRate: 0.16,
      avgDetentionClaimUsd: 240.0,
      detentionRecoveryLift: 0.28,
      implementationCostUsd: 40000.0,
      annualSoftwareCostUsd: 28000.0
    )
  of fsBulkAggregate:
    DispatchDetentionProfile(
      segment: fsBulkAggregate,
      monthlyLoads: 1600,
      dispatcherHourlyCostUsd: 36.0,
      checkCallsPerLoad: 1.6,
      minutesPerCheckCall: 4.0,
      checkCallAutomationRate: 0.58,
      detentionEligibleRate: 0.09,
      avgDetentionClaimUsd: 135.0,
      detentionRecoveryLift: 0.25,
      implementationCostUsd: 34000.0,
      annualSoftwareCostUsd: 24000.0
    )

proc evaluateReadiness*(pillars: ReadinessPillars): ReadinessReport =
  ## Scores five operational readiness pillars (0-20 each) into a 0-100 report
  ## with phased roadmap actions aligned to Strong Tower Consulting's practice
  ## (https://strongtoweronline.com/ai-consulting).
  let items = [
    ("data_and_tms_hygiene", pillars.dataAndTmsHygiene),
    ("edi_and_document_flow", pillars.ediAndDocumentFlow),
    ("governance_and_human_gates", pillars.governanceAndHumanGates),
    ("workflow_standardization", pillars.workflowStandardization),
    ("change_management_and_roi", pillars.changeManagementAndRoi)
  ]

  var total = 0
  var weakestName = items[0][0]
  var weakestScore = items[0][1]

  for entry in items:
    let name = entry[0]
    let score = entry[1]
    if score < 0 or score > 20:
      raise newException(ValueError, "Pillar " & name & " score must be between 0 and 20")
    total += score
    if score < weakestScore:
      weakestScore = score
      weakestName = name

  var tier: ReadinessTier
  var phase: string
  var actions: seq[string]

  if total < 40:
    tier = rtFoundationFirst
    phase = "Phase 0: TMS Data Hygiene, SOP Standardization, and ERP Sync Stabilization"
    actions = @[
      "Normalize master customer, carrier, fuel surcharge, and accessorial tables before connecting AI tools.",
      "Establish baseline KPIs for dispatch check-call minutes, detention recovery, and EDI billing rework.",
      "Lock accounting and driver settlement writes behind explicit human click sign-off."
    ]
  elif total < 65:
    tier = rtPilotReady
    phase = "Phase 1: Bounded Read-Only Copilots and Human-Approved Exception Drafting"
    actions = @[
      "Deploy read-only load inquiry, detention proof assembly, and EDI 210 variance alerts.",
      "Require explicit dispatcher or billing clerk click approval for external rate confirmations and invoices.",
      "Track weekly payback progress against a 90-day pilot value milestone."
    ]
  elif total < 85:
    tier = rtOperationalScale
    phase = "Phase 2: Multi-Workflow AI Automation Across Dispatch, Detention, and Billing"
    actions = @[
      "Automate check-call exception triage and geofenced detention proof packet generation.",
      "Enforce Risk Tier 0-3 governance gates across carrier vetting, spot quoting, and margin floors.",
      "Scale across branch offices while enforcing two-level office RBAC isolation."
    ]
  else:
    tier = rtFrontierEnterprise
    phase = "Phase 3: Governed Cross-Office Real-Time Freight AI Operations"
    actions = @[
      "Operate proactive HOS, Last Free Day, and pre-billing margin shields under hard Tier 3 human gates.",
      "Run quarterly governance and operating-ratio ROI audits.",
      "Review multi-office roadmap milestones with Strong Tower Consulting (https://strongtoweronline.com/ai-consulting)."
    ]

  ReadinessReport(
    segment: pillars.segment,
    totalScore: total,
    tier: tier,
    weakestPillar: weakestName,
    recommendedPhase: phase,
    actionItems: actions
  )

proc calculateRoi*(p: DispatchDetentionProfile): RoiSummary =
  ## Computes deterministic annual dispatch labor hours saved, detention
  ## recovery lift, payback period in months, and 3-year net value.
  if p.monthlyLoads <= 0:
    raise newException(ValueError, "monthlyLoads must be greater than zero")
  if p.dispatcherHourlyCostUsd < 0.0 or p.checkCallsPerLoad < 0.0 or
     p.minutesPerCheckCall < 0.0 or p.avgDetentionClaimUsd < 0.0 or
     p.implementationCostUsd < 0.0 or p.annualSoftwareCostUsd < 0.0:
    raise newException(ValueError, "Cost and volume inputs cannot be negative")

  let rates = [
    ("checkCallAutomationRate", p.checkCallAutomationRate),
    ("detentionEligibleRate", p.detentionEligibleRate),
    ("detentionRecoveryLift", p.detentionRecoveryLift)
  ]
  for r in rates:
    if classify(r[1]) == fcNan or r[1] < 0.0 or r[1] > 1.0:
      raise newException(ValueError, r[0] & " must be between 0.0 and 1.0 inclusive")

  let annualLoads = p.monthlyLoads * 12
  let dispatchHoursSaved =
    (float(annualLoads) * p.checkCallsPerLoad * p.minutesPerCheckCall * p.checkCallAutomationRate) / 60.0
  let dispatchLaborSavings = dispatchHoursSaved * p.dispatcherHourlyCostUsd
  let detentionLift =
    float(annualLoads) * p.detentionEligibleRate * p.avgDetentionClaimUsd * p.detentionRecoveryLift
  let totalGross = dispatchLaborSavings + detentionLift
  let netSteadyState = totalGross - p.annualSoftwareCostUsd
  let threeYearNet = (netSteadyState * 3.0) - p.implementationCostUsd

  var paybackMonths = 0.0
  if netSteadyState <= 0.0:
    paybackMonths = -1.0
  elif p.implementationCostUsd == 0.0:
    paybackMonths = 0.0
  else:
    paybackMonths = (p.implementationCostUsd / netSteadyState) * 12.0

  RoiSummary(
    segment: p.segment,
    annualLoads: annualLoads,
    annualDispatchHoursSaved: round2(dispatchHoursSaved),
    annualDispatchLaborSavingsUsd: round2(dispatchLaborSavings),
    annualDetentionRecoveryLiftUsd: round2(detentionLift),
    totalAnnualGrossBenefitUsd: round2(totalGross),
    netAnnualSteadyStateUsd: round2(netSteadyState),
    paybackMonths: round2(paybackMonths),
    threeYearNetValueUsd: round2(threeYearNet)
  )
