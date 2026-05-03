import 'package:flutter/foundation.dart';
import '../data/models/doctor_model.dart';
import '../data/models/article_model.dart';
import '../data/repositories/doctor_repository.dart';
import '../data/repositories/article_repository.dart';

enum ViewState { idle, loading, success, error }

class HomeViewModel extends ChangeNotifier {
  final IDoctorRepository _doctorRepository;
  final IArticleRepository _articleRepository;

  HomeViewModel({
    required IDoctorRepository doctorRepository,
    required IArticleRepository articleRepository,
  })  : _doctorRepository = doctorRepository,
        _articleRepository = articleRepository;

  // State
  ViewState _state = ViewState.idle;
  List<DoctorModel> _topDoctors = [];
  List<ArticleModel> _articles = [];
  String _searchQuery = '';
  String? _errorMessage;
  int _selectedCategoryIndex = 0;

  // Getters
  ViewState get state => _state;
  List<DoctorModel> get topDoctors => _topDoctors.take(3).toList();
  List<ArticleModel> get articles => _articles;
  String get searchQuery => _searchQuery;
  String? get errorMessage => _errorMessage;
  int get selectedCategoryIndex => _selectedCategoryIndex;
  bool get isLoading => _state == ViewState.loading;

  // Categories
  final List<Map<String, String>> categories = [
    {'label': 'Doctor', 'icon': 'doctor'},
    {'label': 'Pharmacy', 'icon': 'pharmacy'},
    {'label': 'Hospital', 'icon': 'hospital'},
    {'label': 'Ambulance', 'icon': 'ambulance'},
  ];

  Future<void> initialize() async {
    _setState(ViewState.loading);
    try {
      final results = await Future.wait([
        _doctorRepository.getTopDoctors(),
        _articleRepository.getArticles(),
      ]);
      _topDoctors = results[0] as List<DoctorModel>;
      _articles = results[1] as List<ArticleModel>;
      _setState(ViewState.success);
    } catch (e) {
      _errorMessage = e.toString();
      _setState(ViewState.error);
    }
  }

  void onSearchChanged(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void onCategorySelected(int index) {
    _selectedCategoryIndex = index;
    notifyListeners();
  }

  void _setState(ViewState newState) {
    _state = newState;
    notifyListeners();
  }
}
