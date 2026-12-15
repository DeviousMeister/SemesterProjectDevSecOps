FROM python:3.11-slim AS build
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir --target=/app/deps -r requirements.txt
COPY app.py .
FROM gcr.io/distroless/python3-debian12@sha256:2fdb05402a2cf21cf78fdb3ba4c5db167241e9e498140f5bf689d7efb773731f AS runtime
WORKDIR /app
COPY --from=build /app/deps /app/deps
COPY --from=build /app/app.py .
ENV PYTHONPATH=/app/deps
ENV HOST=0.0.0.0
USER nonroot
EXPOSE 3000
CMD ["app.py"]
