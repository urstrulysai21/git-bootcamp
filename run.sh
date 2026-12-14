#!/usr/bin/env bash
# ==============================================================================
# Lunor App Studio - AI Mobile Engineering Platform Launch Script
# ==============================================================================

set -e
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKEND_DIR="${PROJECT_ROOT}/backend"

echo "=================================================================="
echo "  🚀 Starting Lunor App Studio (Mobile Engineering Platform)"
echo "  Cognitive Paradigm: Prompt -> Understand -> Plan -> Build -> Explain -> Learn"
echo "=================================================================="

# Detect Python Environment
PYTHON_BIN=""
if [ -f "${PROJECT_ROOT}/../multilingual-code-agent/backend/venv/bin/python" ]; then
    PYTHON_BIN="${PROJECT_ROOT}/../multilingual-code-agent/backend/venv/bin/python"
elif [ -f "${PROJECT_ROOT}/venv/bin/python" ]; then
    PYTHON_BIN="${PROJECT_ROOT}/venv/bin/python"
elif command -v python3 &> /dev/null; then
    PYTHON_BIN="$(command -v python3)"
else
    echo "❌ Error: Python 3 not found!"
    exit 1
fi

echo "  🐍 Using Python: ${PYTHON_BIN}"
cd "${BACKEND_DIR}"

export PORT="${PORT:-8080}"
export HOST="${HOST:-127.0.0.1}"

echo "  🌐 Web Studio URL: http://${HOST}:${PORT}"
echo "  📚 Swagger API:    http://${HOST}:${PORT}/docs"
echo "=================================================================="

exec "${PYTHON_BIN}" -m uvicorn app:app --host "${HOST}" --port "${PORT}"
