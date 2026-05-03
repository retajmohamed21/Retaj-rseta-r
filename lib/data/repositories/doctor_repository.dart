import '../models/doctor_model.dart';

abstract class IDoctorRepository {
  Future<List<DoctorModel>> getTopDoctors();
  Future<DoctorModel?> getDoctorById(String id);
}

class DoctorRepository implements IDoctorRepository {
  static final List<DoctorModel> _mockDoctors = [
    const DoctorModel(
      id: '1',
      name: 'Dr. Marcus Horizon',
      specialty: 'Chardiologist',
      rating: 4.7,
      distanceMeters: 800,
      imageUrl: 'https://randomuser.me/api/portraits/men/32.jpg',
      reviewCount: 120,
      experience: '10 years',
      about:
          'Dr. Marcus Horizon is a board-certified cardiologist with over 10 years of experience in treating heart conditions.',
    ),
    const DoctorModel(
      id: '2',
      name: 'Dr. Maria Elena',
      specialty: 'Psychologist',
      rating: 4.7,
      distanceMeters: 800,
      imageUrl: 'https://randomuser.me/api/portraits/women/44.jpg',
      reviewCount: 98,
      experience: '8 years',
      about:
          'Dr. Maria Elena specializes in cognitive-behavioral therapy and has helped hundreds of patients overcome anxiety and depression.',
    ),
    const DoctorModel(
      id: '3',
      name: 'Dr. Stefi Jessi',
      specialty: 'Orthopedist',
      rating: 4.7,
      distanceMeters: 800,
      imageUrl: 'https://randomuser.me/api/portraits/women/65.jpg',
      reviewCount: 85,
      experience: '12 years',
      about:
          'Dr. Stefi Jessi is an orthopedic surgeon specializing in sports injuries and joint replacements.',
    ),
    const DoctorModel(
      id: '4',
      name: 'Dr. Gerty Cori',
      specialty: 'Orthopedist',
      rating: 4.7,
      distanceMeters: 800,
      imageUrl: 'https://randomuser.me/api/portraits/women/21.jpg',
      reviewCount: 74,
      experience: '15 years',
      about:
          'Dr. Gerty Cori is a Nobel Prize-winning researcher turned clinical physician specializing in metabolic disorders.',
    ),
    const DoctorModel(
      id: '5',
      name: 'Dr. Diandra',
      specialty: 'Neurologist',
      rating: 4.7,
      distanceMeters: 800,
      imageUrl: 'https://randomuser.me/api/portraits/women/33.jpg',
      reviewCount: 110,
      experience: '9 years',
      about:
          'Dr. Diandra is a neurologist specializing in headaches, epilepsy, and movement disorders.',
    ),
  ];

  @override
  Future<List<DoctorModel>> getTopDoctors() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));
    return _mockDoctors;
  }

  @override
  Future<DoctorModel?> getDoctorById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _mockDoctors.firstWhere((d) => d.id == id);
    } catch (_) {
      return null;
    }
  }
}
