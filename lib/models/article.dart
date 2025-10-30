// Model cho bài báo
// Đại diện cho một bài tin tức từ API
class Article {
  final String title;          // Tiêu đề bài báo
  final String? description;   // Mô tả ngắn
  final String? content;       // Nội dung đầy đủ
  final String? author;        // Tác giả
  final String? urlToImage;    // URL hình ảnh
  final String? url;           // Link bài báo gốc
  final String? publishedAt;   // Ngày xuất bản

  Article({
    required this.title,
    this.description,
    this.content,
    this.author,
    this.urlToImage,
    this.url,
    this.publishedAt,
  });

  // Tạo Article từ JSON (từ API trả về)
  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? 'No Title',
      description: json['description'],
      content: json['content'],
      author: json['author'],
      urlToImage: json['urlToImage'],
      url: json['url'],
      publishedAt: json['publishedAt'],
    );
  }

  // Chuyển Article thành JSON (nếu cần lưu trữ)
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'content': content,
      'author': author,
      'urlToImage': urlToImage,
      'url': url,
      'publishedAt': publishedAt,
    };
  }
}
