FROM python:3.12-slim
WORKDIR /app
COPY server.py index.html ./
ENV BIND_HOST=0.0.0.0
USER nobody
EXPOSE 8000
CMD ["sh", "-c", "PORT=${PORT:-8000} exec python -B server.py"]
