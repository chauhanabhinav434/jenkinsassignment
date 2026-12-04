FROM python:3.12.16-slim 

COPY . /app

WORKDIR /app

CMD [ "python", "sample.py" ]