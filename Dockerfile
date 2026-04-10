FROM litellm/litellm:v1.82.3-stable.patch.4

WORKDIR /app
COPY config.yaml /app/config.yaml

EXPOSE 4000

ENTRYPOINT ["litellm"]
CMD ["--config", "/app/config.yaml", "--host", "0.0.0.0", "--port", "4000"]