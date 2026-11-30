FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt && groupadd -g 10001 reporter && useradd -u 10001 -g reporter reporter && mkdir reports && chown 10001:10001 reports
COPY report.py .
USER 10001:10001
CMD ["python", "report.py"]
