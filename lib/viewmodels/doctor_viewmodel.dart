import 'package:flutter/foundation.dart';
import '../data/models/doctor_model.dart';
import '../data/repositories/doctor_repository.dart';

enum ViewState { idle, loading, success, error }

class DoctorViewModel extends ChangeNotifier {
  final IDoctorRepository _doctorRepository;

  DoctorViewModel({required IDoctorRepository doctorRepository})
      : _doctorRepository = doctorRepository;

  // State
  ViewState _state = ViewState.idle;
  List<DoctorModel> _doctors = [];
  List<DoctorModel> _filteredDoctors = [];
  String _searchQuery = '';
  String? _errorMessage;

  // Getters
  ViewState get state => _state;
  List<DoctorModel> get doctors => _filteredDoctors;
  String get searchQuery => _searchQuery;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _state == ViewState.loading;

  Future<void> loadDoctors() async {
    _setState(ViewState.loading);
    try {
      _doctors = await _doctorRepository.getTopDoctors();
      _applyFilter();
      _setState(ViewState.success);
    } catch (e) {
      _errorMessage = e.toString();
      _setState(ViewState.error);
    }
  }

  void onSearchChanged(String query) {
    _searchQuery = query;
    _applyFilter();
    notifyListeners();
  }

  void _applyFilter() {
    if (_searchQuery.isEmpty) {
      _filteredDoctors = List.from(_doctors);
    } else {
      _filteredDoctors = _doctors.where((doc) {
        return doc.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            doc.specialty.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }
  }

  void _setState(ViewState newState) {
    _state = newState;
    notifyListeners();
  }
}
