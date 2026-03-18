# Define a imagem base do Node.js (versão leve com Alpine Linux)
FROM node:18-alpine3.20

# Cria e define o diretório onde a aplicação vai morar dentro do container
WORKDIR /usr/src/app

# Copia todos os arquivos do seu computador para dentro do container
COPY . .

# Instala as dependências listadas no package.json
RUN npm install

# Compila a aplicação (transpila TypeScript para JS, por exemplo)
RUN npm run build

# Informa que o container ouvirá na porta 3333
EXPOSE 3333

# Comando para iniciar a aplicação quando o container subir
CMD ["npm", "start"]