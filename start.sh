#!/bin/sh
# API inside the container (restarted if it stops), the web app on the public port
# (Render sets $PORT; Hugging Face uses 7860)
( while true; do uvicorn api.main:app --host 127.0.0.1 --port 8000; echo "API stopped, restarting"; sleep 2; done ) &
exec streamlit run app/streamlit_app.py --server.address=0.0.0.0 --server.port=${PORT:-7860} \
     --server.headless=true --browser.gatherUsageStats=false
