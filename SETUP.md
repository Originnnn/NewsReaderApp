# Setup Guide - News Reader App

## 🚀 Hướng dẫn cài đặt chi tiết

### Bước 1: Cài đặt Flutter

Nếu chưa có Flutter, tải và cài đặt từ: https://flutter.dev/docs/get-started/install

Kiểm tra cài đặt:
```bash
flutter doctor
```

### Bước 2: Clone Project

```bash
git clone https://github.com/YOUR_USERNAME/NewsReaderApp.git
cd NewsReaderApp
```

### Bước 3: Cài đặt Dependencies

```bash
flutter pub get
```

### Bước 4: Chạy ứng dụng

#### Option 1: Sử dụng dữ liệu mẫu (Không cần API key)
Chạy ngay mà không cần cấu hình gì:

```bash
# Web
flutter run -d chrome

# Windows
flutter run -d windows

# Android (cần có emulator hoặc thiết bị thật)
flutter run
```

#### Option 2: Sử dụng API thật từ NewsAPI.org

1. **Đăng ký API key:**
   - Truy cập: https://newsapi.org
   - Đăng ký tài khoản miễn phí
   - Copy API key của bạn

2. **Cấu hình API key:**
   - Mở file: `lib/services/news_service.dart`
   - Tìm dòng:
     ```dart
     static const String _apiKey = 'YOUR_API_KEY_HERE';
     static const bool _useMockData = true;
     ```
   - Thay đổi thành:
     ```dart
     static const String _apiKey = 'paste_your_api_key_here';
     static const bool _useMockData = false;
     ```

3. **Chạy ứng dụng:**
   ```bash
   flutter run
   ```

### Bước 5: Platforms cụ thể

#### Web
```bash
# Chrome
flutter run -d chrome

# Edge
flutter run -d edge

# Web server (tự chọn trình duyệt)
flutter run -d web-server --web-port=8080
# Sau đó mở: http://localhost:8080
```

#### Windows
```bash
flutter run -d windows
```

#### Android
```bash
# List devices
flutter devices

# Run on specific device
flutter run -d <device-id>
```

## 🐛 Troubleshooting

### Lỗi: "No devices found"
- Web: Cài đặt Chrome hoặc Edge
- Windows: Đảm bảo đang chạy trên Windows
- Android: Bật USB debugging và kết nối thiết bị

### Lỗi: "pub get failed"
```bash
flutter clean
flutter pub get
```

### Lỗi: API không hoạt động
- Kiểm tra kết nối internet
- Kiểm tra API key đã đúng chưa
- API miễn phí giới hạn 100 requests/ngày

### Lỗi: Build failed
```bash
flutter clean
flutter pub get
flutter run
```

## 📚 Tài liệu tham khảo

- [Flutter Documentation](https://flutter.dev/docs)
- [NewsAPI Documentation](https://newsapi.org/docs)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)

## 💡 Tips

1. Sử dụng hot reload: Press `r` trong terminal khi app đang chạy
2. Sử dụng hot restart: Press `R` 
3. Debug mode có performance thấp hơn release
4. Để build release: `flutter build <platform>`

## 🆘 Cần trợ giúp?

Mở issue tại: https://github.com/YOUR_USERNAME/NewsReaderApp/issues
