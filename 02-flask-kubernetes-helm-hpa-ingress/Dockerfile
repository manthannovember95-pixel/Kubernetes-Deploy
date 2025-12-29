FROM python:3.12-slim
WORKDIR /srv
RUN useradd -m appuser
COPY app/requirements.txt /srv/requirements.txt
RUN pip install --no-cache-dir -r /srv/requirements.txt
COPY app /srv/app
EXPOSE 5000
USER appuser
CMD ["gunicorn","-b","0.0.0.0:5000","app.run:app","--workers","2","--threads","4","--timeout","60"]
