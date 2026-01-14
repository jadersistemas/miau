FROM node:18-alpine

WORKDIR /app

# Copiar os arquivos
COPY atendawpp.exe ./
COPY atendawpp-linux-amd64 ./
COPY sessions.json ./
COPY whatsmeow.db ./

# Se for executável Linux
RUN chmod +x atendawpp-linux-amd64

# Expor a porta da API (ajuste conforme sua API)
EXPOSE 3000

# Comando para iniciar (use o executável Linux no container)
CMD ["./atendawpp-linux-amd64"]