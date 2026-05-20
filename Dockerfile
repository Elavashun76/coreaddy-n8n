FROM n8nio/n8n:latest

USER root
RUN mkdir -p /home/node/.n8n/workflows
COPY workflows/ /home/node/.n8n/workflows/
COPY import-workflows.sh /import-workflows.sh
RUN chmod +x /import-workflows.sh
USER node

EXPOSE 5678
CMD ["/bin/sh", "-c", "/import-workflows.sh && n8n start"]
