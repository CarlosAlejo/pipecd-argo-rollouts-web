
FROM nginx:1.27-alpine

LABEL org.opencontainers.image.title="pipecd-argo-rollouts-web"
LABEL org.opencontainers.image.description="PipeCD and Argo Rollouts web lab"

COPY app/ /usr/share/nginx/html/

EXPOSE 80
