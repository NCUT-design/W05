FROM python:3.15.0a7-slim

LABEL maintainer="NCUT.gamil.com" 

ARG ROOT_DIR=/app

ENV ROOT=${ROOT_DIR} \
    PYTHONENCODING=utf-8

COPY requirements.txt ${ROOT}/requirements.txt

RUN pip3 install --no-cache-dir -r ${ROOT}/requirements.txt

RUN mkdir -p "${ROOT}/src/static/config" && \
    mkdir -p "${ROOT}/src/static/data"

COPY src/*.py ${ROOT}/src/

WORKDIR ${ROOT}

CMD ["python3", "src/app.py"]