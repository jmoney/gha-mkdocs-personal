FROM python:3.13-alpine

COPY bin /app/bin
RUN chmod +x /app/bin/entrypoint.sh

ADD requirements.txt /app/requirements.txt

RUN pip install --no-cache-dir --upgrade pip
RUN pip install --no-cache-dir -r /app/requirements.txt

ADD mkdocs.yml /app/mkdocs.yml
ADD favicon.ico /app/favicon.ico
ADD index.md /app/index.md

COPY hooks /app/hooks
COPY overrides /app/overrides

ENTRYPOINT [ "/app/bin/entrypoint.sh" ]