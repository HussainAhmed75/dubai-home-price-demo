"""Entry point for Streamlit Community Cloud: sets paths, then runs the app with the API in-process."""
import os
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
os.environ.setdefault("DUBAI_HOME", str(ROOT))
os.environ.setdefault("DUBAI_ARTIFACTS", str(ROOT / "artifacts"))
os.environ.setdefault("API_URL", "inprocess")
for p in (str(ROOT / "src"), str(ROOT)):
    if p not in sys.path:
        sys.path.insert(0, p)

exec(compile((ROOT / "app" / "streamlit_app.py").read_text(encoding="utf-8"), str(ROOT / "app" / "streamlit_app.py"), "exec"))
