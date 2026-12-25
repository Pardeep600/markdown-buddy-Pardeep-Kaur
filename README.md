# Markdown Buddy: Synthetic Length-of-Stay Analytics

AI Assistance Declaration: I used Gemini for documentation outlining, Markdown drafting, and formatting suggestions. Prompts used: Seed, refinement, and critique prompts documented in Appendix_AI_Prompts.md. I verified outputs using GitHub Markdown preview, RStudio/Posit Cloud knitting, and manual spot-checks. All final calculations are done by myself. I am responsible for the accuracy and originality of this work.

## Overview

This repository demonstrates AI-assisted, human-verified documentation for an R data science workflow using **synthetic healthcare data** only. It pairs a clean R script with an R Markdown (`.Rmd`) report and reflection notes.

## Key Scripts & Files

- `scripts/patient_length_of_stay.R` — Generates or reads synthetic length-of-stay (LOS) records and computes department-level summary statistics.
- `docs/patient_length_of_stay.Rmd` — R Markdown documentation detailing purpose, inputs, outputs, and reproducible code chunks.
- `Reflection.md` — Responses to the three assignment reflection questions.
- `Appendix_AI_Prompts.md` — Log of prompts and key AI responses.

## Installation

1. Install **R** (>= 4.2) and **RStudio** or **Posit Cloud**.
2. Install `rmarkdown` if you plan to knit the `.Rmd` file:

```r
install.packages("rmarkdown")
