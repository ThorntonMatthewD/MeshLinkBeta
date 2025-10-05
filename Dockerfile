FROM python:3.13-slim

SHELL ["/bin/bash", "-c"]

WORKDIR /app

RUN pip install --upgrade pip

RUN pip install --no-cache-dir pipx && \
  pipx ensurepath && \
	pipx install poetry

COPY . /app

RUN source ~/.bashrc && \
  poetry install --no-interaction --no-ansi

CMD ["python", "main.py"]
