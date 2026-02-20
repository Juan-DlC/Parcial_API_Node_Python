FROM node:18-alpine

WORKDIR /app

# Copiar dependencias
COPY package.json package-lock.json ./

# Instalar dependencias (incluye prod)
RUN npm install

# Copiar el resto del código
COPY . .

# Exponer puerto
EXPOSE 5000

# ❌ NO nodemon
# ✅ Node directo
CMD ["node", "src/index.js"]