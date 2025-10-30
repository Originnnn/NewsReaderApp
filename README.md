# News Reader App 📰

Ứng dụng đọc tin tức Flutter hoàn chỉnh với tích hợp REST API từ NewsAPI.org.

![Flutter](https://img.shields.io/badge/Flutter-3.0+-blue.svg)
![Dart](https://img.shields.io/badge/Dart-3.0+-blue.svg)
![License](https://img.shields.io/badge/License-MIT-green.svg)

## ✨ Tính năng

- ✅ Hiển thị danh sách tin tức với hình ảnh, tiêu đề, mô tả
- ✅ Xem chi tiết bài báo đầy đủ
- ✅ Tìm kiếm tin tức theo từ khóa
- ✅ Loading indicator khi fetch dữ liệu
- ✅ Xử lý lỗi khi mất mạng hoặc API lỗi
- ✅ Pull to refresh
- ✅ Mở link bài báo gốc trong trình duyệt
- ✅ UI responsive và dễ đọc
- ✅ Dữ liệu mẫu sẵn có (không cần API key để test)
- ✅ Hỗ trợ đa nền tảng: Web, Windows, Android

## Cấu trúc Project

```
lib/
├── main.dart                    # Entry point của ứng dụng
├── models/
│   └── article.dart            # Model cho bài báo
├── services/
│   └── news_service.dart       # Service gọi API
└── screens/
    ├── home_screen.dart        # Màn hình danh sách tin tức
    └── article_detail_screen.dart  # Màn hình chi tiết bài báo
```

## 📦 Dependencies

- `http: ^1.1.0` - Gọi REST API
- `cached_network_image: ^3.3.0` - Cache và hiển thị hình ảnh từ URL
- `url_launcher: ^6.2.1` - Mở link trong trình duyệt
- `cupertino_icons: ^1.0.2` - Icon set

## 🚀 Cài đặt và Chạy

### Yêu cầu
- Flutter SDK 3.0 trở lên
- Dart SDK 3.0 trở lên
- IDE: VS Code hoặc Android Studio

### 1. Clone repository

```bash
git clone https://github.com/YOUR_USERNAME/NewsReaderApp.git
cd NewsReaderApp
```

### 2. Cài đặt dependencies

```bash
flutter pub get
```

### 3. Chạy ứng dụng

**Trên Web:**
```bash
flutter run -d chrome
# hoặc
flutter run -d edge
# hoặc sử dụng web server
flutter run -d web-server --web-port=8080
```

**Trên Windows:**
```bash
flutter run -d windows
```

**Trên Android:**
```bash
flutter run -d android
```

## 🔑 Cấu hình API Key

### ⚠️ LƯU Ý BẢO MẬT
**QUAN TRỌNG:** Không bao giờ commit API key thật lên GitHub!

### Sử dụng dữ liệu mẫu (Mặc định)
Ứng dụng đã có sẵn dữ liệu mẫu để test mà không cần API key.

### Sử dụng API thật từ NewsAPI.org

1. Đăng ký tài khoản miễn phí tại: https://newsapi.org
2. Lấy API key của bạn
3. Mở file `lib/services/news_service.dart`
4. Thay đổi:
   ```dart
   static const String _apiKey = 'YOUR_API_KEY_HERE';
   static const bool _useMockData = true;
   ```
   Thành:
   ```dart
   static const String _apiKey = 'your_actual_api_key';
   static const bool _useMockData = false;
   ```

### 🔒 Best Practice (Khuyến nghị cho production)
Để bảo vệ API key, bạn nên:
1. Tạo file `.env` (đã được thêm vào `.gitignore`)
2. Sử dụng package `flutter_dotenv` để load environment variables
3. Không hardcode API key trong source code

## 📱 Tính năng chi tiết

### Màn hình chính (Home Screen)
- Hiển thị danh sách tin tức hàng đầu từ API
- Thanh tìm kiếm với chức năng search theo từ khóa
- Pull to refresh để cập nhật tin mới
- Loading indicator khi đang tải dữ liệu
- Xử lý lỗi và hiển thị thông báo thân thiện
- Card design với hình ảnh, tiêu đề, mô tả, tác giả và thời gian

### Màn hình chi tiết (Detail Screen)
- SliverAppBar với hình ảnh nền
- Hiển thị tiêu đề, tác giả, ngày xuất bản
- Nội dung đầy đủ của bài báo
- Nút "Read Full Article" để mở link gốc trong trình duyệt

### Xử lý dữ liệu
- Sử dụng `FutureBuilder` cho async operations
- Model class với `fromJson` và `toJson` methods
- Service layer riêng biệt cho API calls
- Fallback về dữ liệu mẫu khi API không khả dụng
- Cache hình ảnh với `cached_network_image`

## 🎨 Screenshots

_(Thêm screenshots của ứng dụng ở đây)_

### Giao diện chính
- Danh sách tin tức với card design đẹp mắt
- Hình ảnh được cache và load tối ưu
- Search bar và refresh indicator

### Màn hình chi tiết
- SliverAppBar với hình ảnh lớn
- Nội dung bài viết dễ đọc
- Nút action để mở link gốc

## 🛠️ Công nghệ sử dụng

- **Framework**: Flutter 3.0+
- **Language**: Dart 3.0+
- **State Management**: StatefulWidget với FutureBuilder
- **Architecture**: Clean Architecture với separation of concerns
  - Models: Định nghĩa cấu trúc dữ liệu
  - Services: Xử lý API calls
  - Screens: UI components
- **API**: NewsAPI.org REST API
- **UI/UX**: Material Design 3

## 📂 Cấu trúc thư mục chi tiết

```
NewsReaderApp/
├── lib/
│   ├── main.dart                      # Entry point, MaterialApp config
│   ├── models/
│   │   └── article.dart              # Article model với JSON serialization
│   ├── services/
│   │   └── news_service.dart         # HTTP service, API integration
│   └── screens/
│       ├── home_screen.dart          # Main screen với news list
│       └── article_detail_screen.dart # Detail screen với full content
├── android/                           # Android platform files
├── web/                              # Web platform files  
├── windows/                          # Windows platform files
├── test/                             # Unit tests
├── pubspec.yaml                      # Dependencies configuration
├── analysis_options.yaml             # Dart analyzer configuration
└── README.md                         # Documentation

```

## 🧪 Testing

```bash
# Chạy unit tests
flutter test

# Chạy integration tests
flutter drive --target=test_driver/app.dart
```

## 🐛 Xử lý lỗi

Ứng dụng có xử lý các trường hợp lỗi:
- ✅ Mất kết nối internet
- ✅ API trả về lỗi (400, 401, 429, 500, etc.)
- ✅ Timeout khi gọi API
- ✅ Hình ảnh không load được
- ✅ Dữ liệu trống hoặc null
- ✅ Link URL không hợp lệ

## 📝 Ghi chú

- ✅ Code có chú thích đầy đủ bằng tiếng Việt
- ✅ Tuân thủ best practices của Flutter
- ✅ Xử lý lỗi toàn diện
- ✅ UI responsive cho các kích thước màn hình khác nhau
- ✅ Performance optimization với cached images
- ✅ Clean code với separation of concerns

## 🤝 Đóng góp

Mọi đóng góp đều được chào đón! Hãy tạo pull request hoặc mở issue.

1. Fork repository
2. Tạo branch mới (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Mở Pull Request

## 📄 License

MIT License - xem file [LICENSE](LICENSE) để biết thêm chi tiết.

## 👨‍💻 Tác giả

**Your Name**
- GitHub: [@YOUR_USERNAME](https://github.com/YOUR_USERNAME)

## 🙏 Acknowledgments

- [NewsAPI.org](https://newsapi.org) - Free News API
- [Flutter](https://flutter.dev) - UI Framework
- [Unsplash](https://unsplash.com) - Sample images trong mock data

---

⭐ **Nếu project này hữu ích, hãy cho một star nhé!** ⭐
