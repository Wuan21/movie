# Deploy Instructions for Movie Streaming App

## 📦 Deployment Options

### 🚀 1. Vercel (Recommended - Easiest)

Vercel là platform tốt nhất cho Next.js apps:

#### Bước 1: Chuẩn bị
```bash
npm install -g vercel
```

#### Bước 2: Deploy
```bash
cd d:\movie-streaming-app
vercel
```

#### Bước 3: Cấu hình Environment Variables
- Vào Vercel Dashboard
- Chọn project > Settings > Environment Variables
- Thêm:
  - `NEXT_PUBLIC_TMDB_API_KEY` = `8265bd1679663a7ea12ac168da84d2e8`
  - `NEXT_PUBLIC_APP_NAME` = `CineStream`
  - `NEXT_PUBLIC_APP_URL` = `https://your-domain.vercel.app`

#### Bước 4: Deploy lại
```bash
vercel --prod
```

**✅ Ưu điểm:**
- Tự động detect Next.js
- Free SSL certificate
- CDN global
- Automatic deployments từ Git
- Zero configuration

---

### 🌐 2. Netlify

#### Bước 1: Build static export
```bash
npm run build
```

#### Bước 2: Tạo netlify.toml
```toml
[build]
  command = "npm run build"
  publish = ".next"

[[redirects]]
  from = "/*"
  to = "/index.html"
  status = 200
```

#### Bước 3: Deploy
- Drag & drop folder `.next` lên netlify.com
- Hoặc connect với GitHub repository

---

### 🐳 3. Docker + Any Cloud Provider

#### Dockerfile:
```dockerfile
FROM node:18-alpine AS deps
WORKDIR /app
COPY package*.json ./
RUN npm ci --only=production

FROM node:18-alpine AS builder
WORKDIR /app
COPY . .
COPY --from=deps /app/node_modules ./node_modules
RUN npm run build

FROM node:18-alpine AS runner
WORKDIR /app
ENV NODE_ENV production
RUN addgroup --system --gid 1001 nodejs
RUN adduser --system --uid 1001 nextjs

COPY --from=builder /app/public ./public
COPY --from=builder --chown=nextjs:nodejs /app/.next/standalone ./
COPY --from=builder --chown=nextjs:nodejs /app/.next/static ./.next/static

USER nextjs
EXPOSE 3000
ENV PORT 3000

CMD ["node", "server.js"]
```

#### Build & Run:
```bash
docker build -t movie-streaming-app .
docker run -p 3000:3000 movie-streaming-app
```

---

### ☁️ 4. Traditional Hosting (VPS/Shared Hosting)

#### Bước 1: Build static export
Sửa `next.config.ts`:
```typescript
const nextConfig: NextConfig = {
  output: 'export',
  trailingSlash: true,
  images: {
    unoptimized: true,
    // ... existing config
  },
  // ... rest of config
};
```

#### Bước 2: Build & Export
```bash
npm run build
```

#### Bước 3: Upload
Upload thư mục `out/` lên hosting của bạn

---

## 🔧 Pre-deployment Checklist

- ✅ Build thành công (`npm run build`)
- ✅ Environment variables được setup
- ✅ TMDB API key hợp lệ
- ✅ Images được optimize
- ✅ Performance được kiểm tra

## 🌍 Custom Domain Setup

### Vercel:
1. Vào Project Settings > Domains
2. Add your domain
3. Configure DNS records

### Netlify:
1. Domain management > Add custom domain
2. Configure DNS settings

## 📊 Performance Tips

1. **Enable gzip compression**
2. **Setup CDN**
3. **Configure caching headers**
4. **Monitor with analytics**

## 🔒 Security

- ✅ Environment variables không expose
- ✅ HTTPS được enable
- ✅ Headers security được setup
- ✅ Rate limiting cho API calls

---

**🎉 Recommended: Bắt đầu với Vercel vì nó đơn giản nhất và được tối ưu cho Next.js!**