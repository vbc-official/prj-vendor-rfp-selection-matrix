#!/usr/bin/env python3
"""Python runner and input validator for prj-vendor-rfp-selection-matrix."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "439",
  "slug": "prj-vendor-rfp-selection-matrix",
  "title": "Weighted Vendor Evaluation Matrices and Procurement Due Diligence",
  "description": "Builds weighted RFP scoring matrices, Total Cost of Ownership (TCO) comparisons, and security/legal due-diligence checklists to select external vendors objectively.",
  "category": "Operations, Projects & Leadership",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Business & Technical Requirements",
      "detail": "Must-have functional capabilities, integrations, and scale needs."
    },
    {
      "field": "Budget & Contract Horizon",
      "detail": "Target annual budget, 3-year TCO ceiling, and desired contract term."
    },
    {
      "field": "Compliance & Security Gates",
      "detail": "SOC 2, GDPR/HIPAA, SSO/SAML, SLA uptime, and data residency rules."
    },
    {
      "field": "Evaluation Committee",
      "detail": "Stakeholders from Ops, IT/Security, Finance, and End-Users."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Define Must-Have Gates and Weighted Criteria",
      "actions": [
        "Separate binary Pass/Fail requirements (e.g., SOC 2 Type II, SSO, max budget) from scored criteria.",
        "Assign percentage weights totaling 100% across categories (e.g., Functional Fit 35%, TCO 25%, Security/Reliability 20%, Implementation/Support 20%)."
      ]
    },
    {
      "stepTitle": "Issue Standardized RFP and Demo Script",
      "actions": [
        "Send all shortlisted vendors the exact same requirements questionnaire and pricing template so bids are comparable.",
        "Provide a standardized 45-minute demo script based on real internal workflows rather than letting vendors run generic slide decks."
      ]
    },
    {
      "stepTitle": "Score Proposals Independently and Compute TCO",
      "actions": [
        "Have each committee member score vendors 1-5 per criterion independently before group calibration.",
        "Build a 3-year TCO model including seat growth, overage fees, onboarding services, and internal admin effort."
      ]
    },
    {
      "stepTitle": "Run Reference, Security, and Sandbox Validation",
      "actions": [
        "Conduct 2-3 backchannel/reference calls with current customers of similar size and use case.",
        "Run a time-boxed 1-2 week proof-of-concept or security questionnaire review on the top 2 finalists."
      ]
    },
    {
      "stepTitle": "Negotiate Contract Terms and Document Selection",
      "actions": [
        "Negotiate SLA credits, price-increase caps (e.g., <= 5% at renewal), termination-for-convenience, and data export rights.",
        "Publish a concise Vendor Selection Memo summarizing scores, TCO, risks, and final sign-off."
      ]
    }
  ],
  "rules": [
    "Weighted Score Formula: Total Score = Sum(Criterion Weight % x Normalized Vendor Score).",
    "3-Year TCO Formula: TCO = (Annual License x 3) + Implementation + Migration + Internal Ops Hours - Negotiated Credits.",
    "Gatekeeper Invariant: any vendor failing a mandatory Security/Legal gate is disqualified regardless of functional score."
  ],
  "pitfalls": [
    "Letting vendors dictate the evaluation criteria through polished sales demos.",
    "Comparing Year 1 discounted pricing instead of 3-year un-discounted renewal TCO.",
    "Skipping reference checks with customers who actually implemented the product at your scale."
  ],
  "checklist": [
    "Locked Weighted Scoring Matrix (criteria, weights totaling 100%, 1-5 scoring anchors).",
    "Standardized RFP Questionnaire & Demo Workflow Script.",
    "3-Year TCO Comparison Workbook.",
    "Vendor Selection Decision Memo with security/legal sign-off."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
