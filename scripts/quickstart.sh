#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="439"
SKILL_SLUG="prj-vendor-rfp-selection-matrix"
REPO_URL="https://github.com/vbc-official/prj-vendor-rfp-selection-matrix.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Business & Technical Requirements" "Must-have functional capabilities, integrations, and scale needs."
  printf '  - %s: %s\n' "Budget & Contract Horizon" "Target annual budget, 3-year TCO ceiling, and desired contract term."
  printf '  - %s: %s\n' "Compliance & Security Gates" "SOC 2, GDPR/HIPAA, SSO/SAML, SLA uptime, and data residency rules."
  printf '  - %s: %s\n' "Evaluation Committee" "Stakeholders from Ops, IT/Security, Finance, and End-Users."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Locked Weighted Scoring Matrix (criteria, weights totaling 100%, 1-5 scoring anchors)."
  printf '%s\n' "2. [ ] Standardized RFP Questionnaire & Demo Workflow Script."
  printf '%s\n' "3. [ ] 3-Year TCO Comparison Workbook."
  printf '%s\n' "4. [ ] Vendor Selection Decision Memo with security/legal sign-off."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Define Must-Have Gates and Weighted Criteria"
  printf '   - %s\n' "Separate binary Pass/Fail requirements (e.g., SOC 2 Type II, SSO, max budget) from scored criteria."
  printf '   - %s\n' "Assign percentage weights totaling 100% across categories (e.g., Functional Fit 35%, TCO 25%, Security/Reliability 20%, Implementation/Support 20%)."
  printf '%s\n' "2. Issue Standardized RFP and Demo Script"
  printf '   - %s\n' "Send all shortlisted vendors the exact same requirements questionnaire and pricing template so bids are comparable."
  printf '   - %s\n' "Provide a standardized 45-minute demo script based on real internal workflows rather than letting vendors run generic slide decks."
  printf '%s\n' "3. Score Proposals Independently and Compute TCO"
  printf '   - %s\n' "Have each committee member score vendors 1-5 per criterion independently before group calibration."
  printf '   - %s\n' "Build a 3-year TCO model including seat growth, overage fees, onboarding services, and internal admin effort."
  printf '%s\n' "4. Run Reference, Security, and Sandbox Validation"
  printf '   - %s\n' "Conduct 2-3 backchannel/reference calls with current customers of similar size and use case."
  printf '   - %s\n' "Run a time-boxed 1-2 week proof-of-concept or security questionnaire review on the top 2 finalists."
  printf '%s\n' "5. Negotiate Contract Terms and Document Selection"
  printf '   - %s\n' "Negotiate SLA credits, price-increase caps (e.g., <= 5% at renewal), termination-for-convenience, and data export rights."
  printf '   - %s\n' "Publish a concise Vendor Selection Memo summarizing scores, TCO, risks, and final sign-off."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Weighted Score Formula: Total Score = Sum(Criterion Weight % x Normalized Vendor Score)."
  printf '  * %s\n' "3-Year TCO Formula: TCO = (Annual License x 3) + Implementation + Migration + Internal Ops Hours - Negotiated Credits."
  printf '  * %s\n' "Gatekeeper Invariant: any vendor failing a mandatory Security/Legal gate is disqualified regardless of functional score."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
