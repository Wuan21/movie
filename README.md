# 🎬 CineStream - Hệ thống xem phim trực tuyến

CineStream là một ứng dụng web xem phim hiện đại được xây dựng bằng Next.js, cung cấp trải nghiệm xem phim tuyệt vời với giao diện thân thiện và tính năng đầy đủ.

![CineStream Preview](https://via.placeholder.com/1200x630/1f2937/ffffff?text=CineStream+Movie+Streaming+App)

## ✨ Tính năng chính

### 🎥 Trải nghiệm xem phim
- **Hero Banner**: Hiển thị phim hot với trailer tự động phát
- **Danh mục phim đa dạng**: Trending, Popular, Upcoming, Top Rated
- **Chi tiết phim đầy đủ**: Poster, backdrop, cast, crew, trailer, đánh giá
- **Video Player**: Xem trailer và teaser chất lượng cao từ YouTube

### 🔍 Tìm kiếm và khám phá
- **Tìm kiếm thông minh**: Tìm kiếm phim theo tên với gợi ý
- **Lọc theo thể loại**: 19+ thể loại phim khác nhau
- **Phim tương tự**: Gợi ý phim dựa trên sở thích
- **Pagination**: Tải thêm phim một cách mượt mà

### 🎨 Giao diện hiện đại
- **Responsive Design**: Tối ưu cho mọi thiết bị
- **Dark Theme**: Giao diện tối bảo vệ mắt
- **Animations**: Hiệu ứng mượt mà với Framer Motion
- **Loading States**: Trạng thái tải dữ liệu chuyên nghiệp

### 🚀 Hiệu suất cao
- **Next.js 15**: Framework React hiện đại nhất
- **Image Optimization**: Tối ưu hình ảnh tự động
- **API Caching**: Cache dữ liệu thông minh
- **SEO Friendly**: Tối ưu SEO với metadata đầy đủ

## 🛠️ Công nghệ sử dụng

### Frontend
- **Next.js 15** - React Framework với App Router
- **TypeScript** - Type safety và developer experience
- **Tailwind CSS** - Utility-first CSS framework
- **Framer Motion** - Animation library
- **Lucide React** - Icon library

### API & Data
- **TMDb API** - The Movie Database API
- **Axios** - HTTP client
- **React Hooks** - State management

### Development Tools
- **ESLint** - Code linting
- **Prettier** - Code formatting
- **Turbopack** - Fast bundler cho development

## 📦 Cài đặt và chạy

### Yêu cầu hệ thống
- Node.js 18+ 
- npm, yarn, hoặc pnpm

### Bước 1: Clone repository
```bash
git clone https://github.com/your-username/movie-streaming-app.git
cd movie-streaming-app
```

### Bước 2: Cài đặt dependencies
```bash
npm install
# hoặc
yarn install
# hoặc
pnpm install
```

### Bước 3: Cấu hình environment variables
Tạo file `.env.local` trong thư mục root:

```env
# TMDb API Key - Đăng ký miễn phí tại https://www.themoviedb.org/settings/api
NEXT_PUBLIC_TMDB_API_KEY=your_tmdb_api_key_here

# App Configuration
NEXT_PUBLIC_APP_NAME=CineStream
NEXT_PUBLIC_APP_URL=http://localhost:3000
```

### Bước 4: Chạy development server
```bash
npm run dev
# hoặc
yarn dev
# hoặc
pnpm dev
```

Mở [http://localhost:3000](http://localhost:3000) để xem ứng dụng.

### Bước 5: Build cho production
```bash
npm run build
npm run start
```

## 🔑 Lấy TMDb API Key

1. Truy cập [The Movie Database (TMDb)](https://www.themoviedb.org/)
2. Tạo tài khoản miễn phí
3. Vào **Settings** → **API** 
4. Tạo **API Key** mới
5. Copy API key và paste vào file `.env.local`

## 📁 Cấu trúc project

```
src/
├── app/                    # Next.js App Router
│   ├── movie/[id]/        # Trang chi tiết phim
│   ├── search/            # Trang tìm kiếm
│   ├── trending/          # Trang phim hot
│   ├── genres/            # Trang thể loại
│   ├── genre/[id]/        # Chi tiết thể loại
│   └── popular/           # Trang phim phổ biến
├── components/            # React components
│   ├── layout/           # Layout components
│   ├── movie/            # Movie-related components
│   └── ui/               # Reusable UI components
├── lib/                  # API services
├── types/                # TypeScript type definitions
├── utils/                # Utility functions
└── hooks/                # Custom React hooks
```

## 🎯 Tính năng nổi bật

### MovieCard Component
- Hover effects với animation
- Rating badge và year badge
- Play button overlay
- Responsive design

### Hero Banner
- Auto-play trailer background
- Gradient overlay
- Action buttons (Watch, Info, Favorite)
- Movie metadata (rating, date, genre)

### Search System
- Real-time search suggestions
- Advanced filtering options
- Pagination với infinite scroll
- No results state handling

### Movie Detail Page
- Full movie information display
- Cast and crew showcase
- Video gallery (trailers, teasers)
- Similar movies recommendations

## 🎨 Customization

### Thay đổi theme colors
Chỉnh sửa file `tailwind.config.js`:

```js
module.exports = {
  theme: {
    extend: {
      colors: {
        primary: {
          500: '#your-color', // Màu chính
          600: '#your-darker-color',
        }
      }
    }
  }
}
```

### Thêm thể loại phim mới
Cập nhật `genreIcons` trong `src/app/genres/page.tsx`:

```tsx
const genreIcons: Record<number, React.ComponentType<any>> = {
  // Thêm mapping icon cho genre ID mới
  28: ActionIcon,    // Action
  35: ComedyIcon,    // Comedy
  // ...
};
```

## 🚀 Deployment

### Vercel (Recommended)
1. Push code lên GitHub repository
2. Connect repository với [Vercel](https://vercel.com)
3. Thêm environment variables trong Vercel dashboard
4. Deploy tự động

### Netlify
1. Build project: `npm run build`
2. Upload folder `out` lên Netlify
3. Cấu hình environment variables

### Docker
```dockerfile
FROM node:18-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --only=production
COPY . .
RUN npm run build
EXPOSE 3000
CMD ["npm", "start"]
```

## 🤝 Đóng góp

Chúng tôi hoan nghênh mọi đóng góp! Vui lòng:

1. Fork repository
2. Tạo feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Tạo Pull Request

## 📝 License

Dự án này được phân phối dưới MIT License. Xem file `LICENSE` để biết thêm chi tiết.

## 🙏 Acknowledgments

- [The Movie Database (TMDb)](https://www.themoviedb.org/) - Cung cấp API phim miễn phí
- [Next.js](https://nextjs.org/) - React framework tuyệt vời
- [Tailwind CSS](https://tailwindcss.com/) - CSS framework tiện lợi
- [Lucide Icons](https://lucide.dev/) - Icon library đẹp và đa dạng

## 📞 Liên hệ

- **Email**: contact@cinestream.com
- **GitHub**: [your-github-profile](https://github.com/your-username)
- **Demo**: [https://cinestream-demo.vercel.app](https://cinestream-demo.vercel.app)

---

Được tạo với ❤️ bởi CineStream Team
