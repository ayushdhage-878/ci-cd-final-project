FROM python:3.9-slim

WORKDIR /app

COPY . .

RUN pip install --no-cache-dir Flask gunicorn && \
    if [ -f requirements.txt ]; then pip install --no-cache-dir -r requirements.txt; fi

ENV FLASK_APP=service
ENV PORT=8080

EXPOSE 8080

CMD ["sh", "-c", "flask --app service run --host=0.0.0.0 --port=${PORT}"]
