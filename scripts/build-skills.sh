#!/usr/bin/env bash
#
# Build distributable skill archives from skills/<name>/ directories.
#
# Outputs in dist/:
#   <name>.skill           - zip with friendly extension (claude.ai upload affordance)
#   <name>.zip             - identical bytes, .zip extension (API / enterprise upload)
#   keynote-skills-all.zip - bundle of all skills together (convenience download)
#
# Archive root inside each zip is <name>/SKILL.md per the Agent Skills spec.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS_DIR="${REPO_ROOT}/skills"
DIST_DIR="${REPO_ROOT}/dist"

if [[ ! -d "${SKILLS_DIR}" ]]; then
  echo "error: ${SKILLS_DIR} not found" >&2
  exit 1
fi

rm -rf "${DIST_DIR}"
mkdir -p "${DIST_DIR}"

cd "${SKILLS_DIR}"

skill_count=0
for skill_path in */; do
  name="${skill_path%/}"
  if [[ ! -f "${name}/SKILL.md" ]]; then
    echo "warn: skipping ${name} (no SKILL.md)" >&2
    continue
  fi

  # -X strips extra file attributes for reproducible archives across machines.
  zip -rqX "${DIST_DIR}/${name}.zip" "${name}"
  cp "${DIST_DIR}/${name}.zip" "${DIST_DIR}/${name}.skill"

  echo "built ${name}.skill / ${name}.zip"
  skill_count=$((skill_count + 1))
done

if [[ "${skill_count}" -eq 0 ]]; then
  echo "error: no skills built" >&2
  exit 1
fi

# Convenience bundle of every skill directory in a single archive.
zip -rqX "${DIST_DIR}/keynote-skills-all.zip" */
echo "built keynote-skills-all.zip (${skill_count} skills)"

cd "${REPO_ROOT}"
ls -lh "${DIST_DIR}"
