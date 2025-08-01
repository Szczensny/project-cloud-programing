FROM python:3.10

EXPOSE 8503
WORKDIR /app
COPY ./app/ /app/

RUN pip install -r /app/requirements.txt

CMD ["streamlit", "run", "/app/home.py", "--server.port=8503", "--server.address=0.0.0.0"]

