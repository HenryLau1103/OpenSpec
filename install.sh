#!/usr/bin/env bash
set -e

REPO="HenryLau1103/OpenSpec"
BRANCH="main"
BASE_URL="https://raw.githubusercontent.com/${REPO}/${BRANCH}"

# Skills to install
SKILLS=(
  "openspec-apply-change"
  "openspec-archive-change"
  "openspec-explore"
  "openspec-propose"
  "openspec-report-issue"
  "openspec-close-issue"
  "openspec-fix-issue"
)

# Prompts to install
PROMPTS=(
  "opsx-apply"
  "opsx-archive"
  "opsx-explore"
  "opsx-propose"
  "opsx-report-issue"
  "opsx-close-issue"
  "opsx-fix-issue"
)

echo "Installing OpenSpec skills (HenryLau1103 edition)..."

# Install skills
for skill in "${SKILLS[@]}"; do
  dir=".github/skills/${skill}"
  mkdir -p "$dir"
  curl -fsSL "${BASE_URL}/.github/skills/${skill}/SKILL.md" -o "${dir}/SKILL.md"
  echo "  ✓ ${skill}"
done

# Install prompts
mkdir -p ".github/prompts"
for prompt in "${PROMPTS[@]}"; do
  curl -fsSL "${BASE_URL}/.github/prompts/${prompt}.prompt.md" -o ".github/prompts/${prompt}.prompt.md"
  echo "  ✓ ${prompt}"
done

echo ""
echo "Done! Skills installed to .github/skills/ and prompts to .github/prompts/"
echo "Also make sure openspec/ directory structure exists:"
echo "  mkdir -p openspec/changes/archive openspec/issues/archive openspec/specs"
