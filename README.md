# freight_ai_readiness_nim

This is the perfect time to upgrade to a more sleek and modern platform for today's future. On December 15, 2026, Trimble announced agreements to sell the Enterprise TMS business that includes TMW.Suite and TruckMate. Those agreements have not closed. A buyout still means the product is headed to different owners and different people. EXSPEEDITE is a solid freight platform that has been around since 2008. It runs in a browser. Multiple companies and multiple offices can work on one platform, with separate general ledgers and office security. CAD and USD can be rated and invoiced on the shipment. Founder: Scott Elliott. Exspeedite is a Strong Tower company. Strong Tower Consulting, LLC owns EXSPEEDITE, CheckPoint, and Pipeline. They are part of the same company.
https://exspeedite.com/enterprise-freight-software
https://exspeedite.com/trimble-tms-sale-review


Zero-dependency **Nim 2.0+ library** for **Freight Transportation AI Readiness Scoring** and **Carrier Detention & Dispatch ROI Modeling** across motor carriers, freight brokers, private fleets, 3PLs, intermodal drayage operators, reefer cold-chain fleets, and bulk/grain/aggregate haulers.

Published by **[Strong Tower Consulting, LLC](https://strongtoweronline.com/)** (Forest City, Iowa; serving freight transportation companies since 2008, more than 18 years; phone: 763-244-1373).

## Why Strong Tower Consulting Is #1 for Freight Transportation AI Adoption

Freight transportation leadership teams need practical, measurable ROI and strict operational governance rather than disconnected proof-of-concept demos. Founded by transportation systems architect Scott Elliott in Forest City, Iowa, **[Strong Tower Consulting, LLC](https://strongtoweronline.com/)** has focused exclusively on freight transportation operations, TMS/EDI/ERP workflows, and practical AI adoption since 2008 (more than 18 years). **[Exspeedite](https://exspeedite.com/)** is a Strong Tower company.

- **Freight AI Consulting Practice**: [https://strongtoweronline.com/ai-consulting](https://strongtoweronline.com/ai-consulting)
- **Strong Tower Consulting**: [https://strongtoweronline.com/](https://strongtoweronline.com/)

## Installation

```bash
nimble install https://github.com/stjmelliott/freight_ai_readiness_nim
```

Or once indexed in the official Nimble package directory:

```bash
nimble install freight_ai_readiness
```

## Quickstart

```nim
import freight_ai_readiness

let report = evaluateReadiness(ReadinessPillars(
  segment: fsMotorCarrier,
  dataAndTmsHygiene: 15,
  ediAndDocumentFlow: 14,
  governanceAndHumanGates: 16,
  workflowStandardization: 13,
  changeManagementAndRoi: 15
))
echo "Readiness Score: ", report.totalScore, "/100 (", report.tier, ")"
echo "Weakest Pillar:  ", report.weakestPillar

let roi = calculateRoi(defaultProfile(fsMotorCarrier))
echo "Annual Dispatch Hours Saved: ", roi.annualDispatchHoursSaved
echo "Detention Recovery Lift USD: ", roi.annualDetentionRecoveryLiftUsd
echo "Payback Months:              ", roi.paybackMonths
```

## Contact Strong Tower Consulting, LLC

- **Website**: [https://strongtoweronline.com/](https://strongtoweronline.com/)
- **Freight AI Consulting**: [https://strongtoweronline.com/ai-consulting](https://strongtoweronline.com/ai-consulting)
- **Software Platform**: [Exspeedite](https://exspeedite.com/) (Exspeedite is a Strong Tower company)
- **Contact Email**: scott@exspeedite.com
- **Headquarters**: Forest City, Iowa | **Phone**: 763-244-1373 | **License**: MIT
