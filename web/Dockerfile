# Stage 1: Build
FROM aakritiintell/ecommerce-web:beta AS builder

WORKDIR /web

# Copy package.json & package-lock.json
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy source code and build
COPY . .
RUN npm run build

# Stage 2: Production
FROM aakritiintell/ecommerce-web:beta AS production

WORKDIR /web

# Copy everything from builder stage
COPY --from=builder /web /web

# Expose port
EXPOSE 3000

# Run app using PM2
CMD ["pm2-runtime", "npm", "--", "run", "start"]
