# Hugging Face Space (Docker SDK): the price API and the web app in one container.
ARG BASE_IMAGE=python:3.12-slim
FROM ${BASE_IMAGE}
RUN (ldconfig -p | grep -q libgomp.so.1) || \
    (apt-get update && apt-get install -y --no-install-recommends libgomp1 && rm -rf /var/lib/apt/lists/*)
RUN useradd -m -u 1000 user || true
WORKDIR /app
COPY requirements.txt .
RUN --mount=type=secret,id=pip_ca,required=false \
    if [ -f /run/secrets/pip_ca ]; then export PIP_CERT=/run/secrets/pip_ca; fi; \
    pip install --no-cache-dir -r requirements.txt
COPY --chown=1000:1000 . /app
ENV DUBAI_HOME=/app DUBAI_ARTIFACTS=/app/artifacts PYTHONPATH=/app/src:/app \
    API_URL=http://127.0.0.1:8000 PYTHONUNBUFFERED=1
USER 1000
EXPOSE 7860
CMD ["sh", "start.sh"]
