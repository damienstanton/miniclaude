FROM node:alpine

RUN apk add --no-cache bash git jq github-cli

RUN npm install -g @anthropic-ai/claude-code

ENV ANTHROPIC_BASE_URL="http://host.docker.internal:11434"
ENV ANTHROPIC_AUTH_TOKEN="ollama"
ENV ANTHROPIC_API_KEY="" 

USER node

WORKDIR /sandbox
ENTRYPOINT ["claude"]