import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article.dart';

// Service để gọi API tin tức
class NewsService {
  // API Key từ NewsAPI.org
  // QUAN TRỌNG: Thay YOUR_API_KEY_HERE bằng API key thật của bạn
  // Đăng ký miễn phí tại: https://newsapi.org
  // LƯU Ý: Không commit API key thật lên GitHub!
  static const String _apiKey = 'YOUR_API_KEY_HERE';
  static const String _baseUrl = 'https://newsapi.org/v2';
  
  // Sử dụng dữ liệu mẫu khi chưa có API key
  // Đổi thành false khi đã có API key thật
  static const bool _useMockData = true;

  // Lấy danh sách tin tức hàng đầu
  Future<List<Article>> fetchTopHeadlines({String country = 'us'}) async {
    try {
      // Nếu sử dụng dữ liệu mẫu
      if (_useMockData || _apiKey == 'YOUR_API_KEY_HERE') {
        return _getMockArticles();
      }

      // Gọi API thực
      final url = Uri.parse('$_baseUrl/top-headlines?country=$country&apiKey=$_apiKey');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        // Parse JSON
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> articlesJson = data['articles'];
        
        // Chuyển đổi JSON thành List<Article>
        return articlesJson
            .map((json) => Article.fromJson(json))
            .toList();
      } else {
        throw Exception('Failed to load news: ${response.statusCode}');
      }
    } catch (e) {
      // Nếu có lỗi, trả về dữ liệu mẫu
      print('Error fetching news: $e');
      return _getMockArticles();
    }
  }

  // Tìm kiếm tin tức theo từ khóa
  Future<List<Article>> searchNews(String query) async {
    try {
      if (_useMockData || _apiKey == 'YOUR_API_KEY_HERE') {
        // Lọc dữ liệu mẫu theo từ khóa
        return _getMockArticles()
            .where((article) => 
                article.title.toLowerCase().contains(query.toLowerCase()) ||
                (article.description?.toLowerCase().contains(query.toLowerCase()) ?? false))
            .toList();
      }

      final url = Uri.parse('$_baseUrl/everything?q=$query&apiKey=$_apiKey');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> articlesJson = data['articles'];
        
        return articlesJson
            .map((json) => Article.fromJson(json))
            .toList();
      } else {
        throw Exception('Failed to search news: ${response.statusCode}');
      }
    } catch (e) {
      print('Error searching news: $e');
      return [];
    }
  }

  // Dữ liệu tin tức mẫu để test ứng dụng
  List<Article> _getMockArticles() {
    return [
      Article(
        title: 'Flutter 3.16 Released with Enhanced Performance',
        description: 'Google announces Flutter 3.16 with major improvements in performance, new widgets, and better debugging tools.',
        content: 'Flutter 3.16 brings significant improvements to the framework including better performance, new Material 3 widgets, improved debugging capabilities, and enhanced support for web and desktop platforms. The release focuses on developer productivity and app performance.',
        author: 'Flutter Team',
        urlToImage: 'https://storage.googleapis.com/cms-storage-bucket/6e19fee6b47b36ca613f.png',
        url: 'https://flutter.dev',
        publishedAt: '2024-10-25T10:00:00Z',
      ),
      Article(
        title: 'AI Revolution: ChatGPT-5 Coming Soon',
        description: 'OpenAI hints at the upcoming release of ChatGPT-5 with groundbreaking capabilities in reasoning and multimodal understanding.',
        content: 'OpenAI has announced that ChatGPT-5 is in development and will feature advanced reasoning capabilities, better understanding of context, and enhanced multimodal abilities. The new version promises to be a significant leap forward in AI technology.',
        author: 'Tech News Daily',
        urlToImage: 'https://images.unsplash.com/photo-1677442136019-21780ecad995?w=800',
        url: 'https://openai.com',
        publishedAt: '2024-10-26T14:30:00Z',
      ),
      Article(
        title: 'Climate Summit 2024: Major Agreements Reached',
        description: 'World leaders commit to ambitious carbon reduction targets at the annual climate conference.',
        content: 'The 2024 Climate Summit concluded with historic agreements on carbon emissions reduction. Over 150 countries have committed to reaching net-zero emissions by 2050, with immediate actions planned for renewable energy investments and forest conservation.',
        author: 'Global News Network',
        urlToImage: 'https://images.unsplash.com/photo-1569163139394-de4798aa62b6?w=800',
        url: 'https://example.com/climate',
        publishedAt: '2024-10-27T09:15:00Z',
      ),
      Article(
        title: 'SpaceX Successfully Launches Mars Mission',
        description: 'SpaceX achieves another milestone with successful launch of cargo mission to Mars.',
        content: 'SpaceX has successfully launched its latest cargo mission to Mars, carrying supplies and equipment for future human missions. The Starship rocket performed flawlessly during launch and is now on its trajectory to the Red Planet.',
        author: 'Space Explorer',
        urlToImage: 'https://images.unsplash.com/photo-1516849841032-87cbac4d88f7?w=800',
        url: 'https://spacex.com',
        publishedAt: '2024-10-28T16:45:00Z',
      ),
      Article(
        title: 'New Study Reveals Benefits of Mediterranean Diet',
        description: 'Research shows Mediterranean diet significantly reduces risk of heart disease and improves longevity.',
        content: 'A comprehensive 10-year study has found that people following a Mediterranean diet have a 30% lower risk of heart disease and tend to live longer, healthier lives. The diet emphasizes fruits, vegetables, whole grains, and healthy fats.',
        author: 'Health Today',
        urlToImage: 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=800',
        url: 'https://example.com/health',
        publishedAt: '2024-10-29T11:20:00Z',
      ),
      Article(
        title: 'Electric Vehicles Reach 50% Market Share in Norway',
        description: 'Norway leads the world in EV adoption with electric vehicles now representing half of all car sales.',
        content: 'Norway has reached a historic milestone with electric vehicles accounting for 50% of all new car sales. The country\'s success is attributed to government incentives, extensive charging infrastructure, and strong environmental awareness.',
        author: 'Auto World',
        urlToImage: 'https://images.unsplash.com/photo-1593941707882-a5bba14938c7?w=800',
        url: 'https://example.com/ev',
        publishedAt: '2024-10-30T08:00:00Z',
      ),
    ];
  }
}
