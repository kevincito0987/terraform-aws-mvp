# 1. Imagen base ligera sobre Debian 12 Bookworm
FROM mcr.microsoft.com/devcontainers/base:bookworm

LABEL org.opencontainers.image.title="terraform-aws-mvp" \
      org.opencontainers.image.description="Entorno de desarrollo endurecido para Terraform con AWS" \
      org.opencontainers.image.version="1.0.0"

USER root

# 2. Instalación mínima de dependencias sin paquetes recomendados
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
    git \
    curl \
    unzip \
    gnupg \
    ca-certificates \
 && apt-get clean \
 && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

# 3. Instalación de Terraform (versión fijada para reproducibilidad)
ARG TERRAFORM_VERSION="1.9.8"
RUN ARCH=$(dpkg --print-architecture) \
 && curl -fsSL "https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/terraform_${TERRAFORM_VERSION}_linux_${ARCH}.zip" -o /tmp/terraform.zip \
 && unzip /tmp/terraform.zip -d /usr/local/bin/ \
 && chmod +x /usr/local/bin/terraform \
 && rm -f /tmp/terraform.zip

# 4. Directorios de trabajo y caché para el usuario 'vscode'
RUN mkdir -p /workspaces /home/vscode/.vscode-server /home/vscode/.terraform.d/plugin-cache \
 && chown -R vscode:vscode /workspaces /home/vscode

ENV TF_PLUGIN_CACHE_DIR="/home/vscode/.terraform.d/plugin-cache"

WORKDIR /workspaces

# Ejecutar con privilegios limitados
USER vscode