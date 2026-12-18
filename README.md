# Weighted Vendor Evaluation Matrices and Procurement Due Diligence (Xây dựng ma trận đánh giá nhà cung cấp có trọng số và thẩm định mua sắm)

> **Category / Danh mục:** Operations, Projects & Leadership | **Repository:** `vbc-official/prj-vendor-rfp-selection-matrix` | **License:** MIT

- **EN:** Builds weighted RFP scoring matrices, Total Cost of Ownership (TCO) comparisons, and security/legal due-diligence checklists to select external vendors objectively.
- **VI:** **Xây dựng ma trận đánh giá nhà cung cấp có trọng số và thẩm định mua sắm** - Thiết lập bảng chấm điểm RFP có trọng số, so sánh tổng chi phí sở hữu TCO và checklist thẩm định bảo mật-pháp lý để lựa chọn nhà cung cấp khách quan.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Weighted Vendor Evaluation Matrices and Procurement Due Diligence** (**Xây dựng ma trận đánh giá nhà cung cấp có trọng số và thẩm định mua sắm**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Selecting a mission-critical SaaS platform, agency, or infrastructure vendor where switching costs are high.
- Replacing gut-feel or salesperson-driven vendor picks with an auditable, stakeholder-aligned RFP process.
- Evaluating competing proposals that bundle pricing, implementation fees, and SLAs differently.

**Sample Prompts (EN / VI):**
- *"Use `prj-vendor-rfp-selection-matrix` to execute Weighted Vendor Evaluation Matrices and Procurement Due Diligence for my current project."*
- *"Áp dụng skill `prj-vendor-rfp-selection-matrix` (Xây dựng ma trận đánh giá nhà cung cấp có trọng số và thẩm định mua sắm) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Weighted Vendor Evaluation Matrices and Procurement Due Diligence."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Lock evaluation criteria and category weights before opening vendor proposals to prevent post-hoc bias.
- Evaluate 3-year Total Cost of Ownership (licensing + implementation + training + support + switching), not just Year 1 sticker price.
- Enforce hard Pass/Fail security, compliance, and data-residency gates before scoring nice-to-have features.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Business & Technical Requirements** | Must-have functional capabilities, integrations, and scale needs. |
| **Budget & Contract Horizon** | Target annual budget, 3-year TCO ceiling, and desired contract term. |
| **Compliance & Security Gates** | SOC 2, GDPR/HIPAA, SSO/SAML, SLA uptime, and data residency rules. |
| **Evaluation Committee** | Stakeholders from Ops, IT/Security, Finance, and End-Users. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Business & Technical Requirements": "<Must-have functional capabilities, integrations,>",
  "Budget & Contract Horizon": "<Target annual budget, 3-year TCO ceiling, and de>",
  "Compliance & Security Gates": "<SOC 2, GDPR/HIPAA, SSO/SAML, SLA uptime, and dat>",
  "Evaluation Committee": "<Stakeholders from Ops, IT/Security, Finance, and>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Define Must-Have Gates and Weighted Criteria
  - Separate binary Pass/Fail requirements (e.g., SOC 2 Type II, SSO, max budget) from scored criteria.
  - Assign percentage weights totaling 100% across categories (e.g., Functional Fit 35%, TCO 25%, Security/Reliability 20%, Implementation/Support 20%).

### Step 2: Issue Standardized RFP and Demo Script
  - Send all shortlisted vendors the exact same requirements questionnaire and pricing template so bids are comparable.
  - Provide a standardized 45-minute demo script based on real internal workflows rather than letting vendors run generic slide decks.

### Step 3: Score Proposals Independently and Compute TCO
  - Have each committee member score vendors 1-5 per criterion independently before group calibration.
  - Build a 3-year TCO model including seat growth, overage fees, onboarding services, and internal admin effort.

### Step 4: Run Reference, Security, and Sandbox Validation
  - Conduct 2-3 backchannel/reference calls with current customers of similar size and use case.
  - Run a time-boxed 1-2 week proof-of-concept or security questionnaire review on the top 2 finalists.

### Step 5: Negotiate Contract Terms and Document Selection
  - Negotiate SLA credits, price-increase caps (e.g., <= 5% at renewal), termination-for-convenience, and data export rights.
  - Publish a concise Vendor Selection Memo summarizing scores, TCO, risks, and final sign-off.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Weighted Score Formula: Total Score = Sum(Criterion Weight % x Normalized Vendor Score).
- 3-Year TCO Formula: TCO = (Annual License x 3) + Implementation + Migration + Internal Ops Hours - Negotiated Credits.
- Gatekeeper Invariant: any vendor failing a mandatory Security/Legal gate is disqualified regardless of functional score.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Letting vendors dictate the evaluation criteria through polished sales demos.
- [!] Comparing Year 1 discounted pricing instead of 3-year un-discounted renewal TCO.
- [!] Skipping reference checks with customers who actually implemented the product at your scale.

### Verification Checklist
- [ ] Locked Weighted Scoring Matrix (criteria, weights totaling 100%, 1-5 scoring anchors).
- [ ] Standardized RFP Questionnaire & Demo Workflow Script.
- [ ] 3-Year TCO Comparison Workbook.
- [ ] Vendor Selection Decision Memo with security/legal sign-off.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/prj-vendor-rfp-selection-matrix.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\prj-vendor-rfp-selection-matrix` (Windows) or `~/.gemini/config/plugins/prj-vendor-rfp-selection-matrix` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/prj-vendor-rfp-selection-matrix/` into `.agents/skills/prj-vendor-rfp-selection-matrix` or `.claude/skills/prj-vendor-rfp-selection-matrix`.

### Repository Layout / Cấu trúc tệp
```text
prj-vendor-rfp-selection-matrix/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/prj-vendor-rfp-selection-matrix/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
