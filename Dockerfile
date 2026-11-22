FROM python

WORKDIR /app

ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1

RUN useradd --uid 10001 --create-home --shell /usr/sbin/nologin appuser && mkdir -p /data && chown -R appuser:appuser /data /app

COPY app/requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

COPY --chown=appuser:appuser app/ ./

USER 10001

EXPOSE 8080

CMD ["python", "app.py"]
