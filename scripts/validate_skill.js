#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
