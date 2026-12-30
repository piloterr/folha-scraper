#!/usr/bin/env bash
# Folha de S.Paulo Article API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./article.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/folha/article" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www1.folha.uol.com.br/mundo/2026/12/eua-atacaram-cuba-com-cacas-avancados-e-32-bombas-guiadas.shtml
