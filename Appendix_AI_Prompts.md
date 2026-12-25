# Appendix: AI Prompts & Key Responses

- **AI Tool:** Gemini
- **Version:** Web Interface
- **Date:** December 25, 2026
- **Data Privacy Note:** Only synthetic healthcare data (`patient_length_of_stay.R`) was referenced. No real, personal, or patient data (PHI) was uploaded.

---

## Step 1: Understand Markdown Structure and Documentation Goals

### 1.1 Seed Prompt
> "Explain what sections a good GitHub README for an R data analysis project should include."

**Key AI Response:**
Recommended core sections for an R project README: Project Title & Overview, Objectives, Repository Structure, Installation & Dependencies, Usage / Example Code, Data Description (noting synthetic data), Outputs, License, and Attribution/Disclosure.

### 1.2 Refinement Prompt
> "Revise the sections list so it's concise and uses Markdown headers and bullet formatting."

**Key AI Response:**
Returned a clean, scannable Markdown outline using `##` headers and concise bullet points covering Overview, Key Scripts & Files, Installation, Example Usage, License, and AI Assistance Disclosure.

### 1.3 Critique / Validation Prompt
> "Check the Markdown syntax for correctness and readability."

**Key AI Response:**
Confirmed proper heading hierarchy (`#` → `##`), balanced fenced code blocks (` ```r `), and consistent bullet indentation with no broken formatting.

**Verification Check:** Compared the outline against open-source R repositories (such as `tidyverse` packages) and confirmed it matches standard R project README structure.

---

## Step 2: Generate an AI-Assisted Draft of Your `README.md`

### 2.1 Seed Prompt
> "Here's a summary of my R project: A synthetic healthcare analytics project in R that uses `scripts/patient_length_of_stay.R` to generate or load synthetic hospital length-of-stay (LOS) records and compute department-level summary statistics (count, mean, median), documented with `docs/patient_length_of_stay.Rmd` and requiring base R plus `rmarkdown`. Generate a professional README.md file using Markdown."

**Key AI Response:**
Generated a complete `README.md` draft with project overview, file descriptions, setup notes, and summary explanation.

### 2.2 Refinement Prompt
> "Add sections for Installation, Example Code, and License. Keep tone concise and professional."

**Key AI Response:**
Added `## Installation` (with R version and `install.packages("rmarkdown")`), `## Example Usage` (showing `source("scripts/patient_length_of_stay.R")` and `summarize_los()`), and `## License` (MIT License) in a concise, professional tone.

### 2.3 Critique / Validation Prompt
> "Review the Markdown for syntax errors and suggest 2 improvements for clarity."

**Key AI Response:**
Confirmed valid Markdown syntax and suggested:
1. Explicitly placing the required **AI Assistance Declaration** at the very top of the file.
2. Adding a brief **AI Assistance Disclosure** section at the bottom summarizing the tool, prompts, and manual edits made.

**Verification Check:** Committed and previewed `README.md` on GitHub to confirm all headings, lists, and R code blocks render properly.

---

## Step 3: Document a Single R Script with R Markdown (`.Rmd`)

### 3.1 Seed Prompt
> "Here's my R script description: `scripts/patient_length_of_stay.R` reads an optional CSV (`data/synthetic_los.csv`) or generates 100 synthetic patient LOS rows using `set.seed(400)`, aggregates `los_days` by `department` (n, mean, median), and writes `output/los_summary.csv`. Suggest Markdown formatting and code block examples."

**Key AI Response:**
Suggested an R Markdown (`.Rmd`) structure with a YAML header (`title`, `output: html_document`), short introductory text, and fenced R code chunks showing how to source and display the summary table.

### 3.2 Refinement Prompt
> "Add syntax highlighting and improve section organization (e.g., # Purpose, ## Inputs, ## Outputs)."

**Key AI Response:**
Reorganized the `.Rmd` file using `# Purpose`, `## Inputs`, `## Outputs`, and `## Code Example` headers, and added ` ```r ` syntax highlighting with `knitr::kable(results)` for clean table output.

### 3.3 Critique / Validation Prompt
> "Is the Markdown consistent with RMarkdown best practices?"

**Key AI Response:**
Confirmed valid YAML front matter, proper heading hierarchy, relative file path (`../scripts/patient_length_of_stay.R`) from inside the `docs/` folder, and reproducible synthetic data handling.

**Verification Check:** Reviewed formatting and code chunk syntax for knitting/previewing cleanly in RStudio /
