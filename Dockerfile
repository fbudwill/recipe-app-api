FROM python:3.12-alpine
LABEL authors="Frank Budwillat (fbudwill)"

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

COPY ./requirements.txt /requirements.txt

RUN set -eux && \
    apk add --no-cache \
        postgresql-client \
        libpq \
        libjpeg-turbo \
        zlib && \
    apk add --no-cache --virtual .tmp-build-deps \
        build-base \
        linux-headers \
        postgresql-dev \
        libjpeg-turbo-dev \
        zlib-dev && \
    pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r /requirements.txt && \
    apk del .tmp-build-deps

RUN mkdir -p /app /vol/web/media /vol/web/static && \
    adduser -D -H -s /sbin/nologin user && \
    chown -R user:user /app /vol/web && \
    chmod -R 755 /vol/web

WORKDIR /app
COPY --chown=user:user ./app /app

USER user
