FROM python:3.9-slim
WORKDIR /app
COPY . .
RUN pip install --no-cache-dir Flask gunicorn nose
EXPOSE 8080
ENV PORT=8080
CMD ["sh", "-c", "flask --app service run --host=0.0.0.0 --port=${PORT}"]
