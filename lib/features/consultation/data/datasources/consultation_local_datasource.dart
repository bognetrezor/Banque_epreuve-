import 'dart:math';
import '../models/epreuve_model.dart';
import '../models/filiere_model.dart';
import '../models/matiere_model.dart';
import '../models/niveau_model.dart';
import '../models/session_model.dart';

/// Interface du datasource local pour la consultation
abstract class ConsultationLocalDataSource {
  Future<List<NiveauModel>> getNiveaux();
  Future<List<FiliereModel>> getFilieres(String niveauNom);
  Future<List<MatiereModel>> getMatieres(String filiereNom);
  Future<List<SessionModel>> getSessions(String matiereNom);
  Future<List<EpreuveModel>> getEpreuves(String sessionPeriode, {
    required String niveau,
    required String filiere,
    required String matiere,
  });
  Future<List<EpreuveModel>> searchEpreuves(String query);
  Future<EpreuveModel> getEpreuveById(String id);
}

/// Implémentation du datasource local avec données mock
/// Migré depuis lib/repositories/data_provider.dart
class ConsultationLocalDataSourceImpl implements ConsultationLocalDataSource {
  // Niveaux académiques
  final List<NiveauModel> _niveaux = const [
    NiveauModel(nom: 'BTS'),
    NiveauModel(nom: 'Licence'),
  ];

  // Filières par niveau
  final Map<String, List<FiliereModel>> _filieres = const {
    'BTS': [
      FiliereModel(nom: 'Génie Logiciel', niveauParent: 'BTS'),
      FiliereModel(nom: 'Réseaux', niveauParent: 'BTS'),
      FiliereModel(nom: 'Comptabilité', niveauParent: 'BTS'),
      FiliereModel(nom: 'Marketing', niveauParent: 'BTS'),
    ],
    'Licence': [
      FiliereModel(nom: 'Génie Logiciel', niveauParent: 'Licence'),
      FiliereModel(nom: 'Réseaux', niveauParent: 'Licence'),
      FiliereModel(nom: 'Multimédia', niveauParent: 'Licence'),
      FiliereModel(nom: 'Systèmes Embarqués', niveauParent: 'Licence'),
    ],
  };

  // Matières par filière
  final Map<String, List<MatiereModel>> _matieres = const {
    'Génie Logiciel': [
      MatiereModel(nom: 'Programmation', filiereParent: 'Génie Logiciel'),
      MatiereModel(nom: 'Base de Données', filiereParent: 'Génie Logiciel'),
      MatiereModel(nom: 'Analyse', filiereParent: 'Génie Logiciel'),
      MatiereModel(nom: 'Conception', filiereParent: 'Génie Logiciel'),
      MatiereModel(nom: 'Algorithmes', filiereParent: 'Génie Logiciel'),
    ],
    'Réseaux': [
      MatiereModel(nom: 'Protocoles', filiereParent: 'Réseaux'),
      MatiereModel(nom: 'Administration', filiereParent: 'Réseaux'),
      MatiereModel(nom: 'Sécurité', filiereParent: 'Réseaux'),
      MatiereModel(nom: 'Architecture', filiereParent: 'Réseaux'),
    ],
    'Multimédia': [
      MatiereModel(nom: 'Design', filiereParent: 'Multimédia'),
      MatiereModel(nom: 'Animation', filiereParent: 'Multimédia'),
      MatiereModel(nom: 'Montage', filiereParent: 'Multimédia'),
      MatiereModel(nom: 'Web', filiereParent: 'Multimédia'),
    ],
    'Comptabilité': [
      MatiereModel(nom: 'Comptabilité Générale', filiereParent: 'Comptabilité'),
      MatiereModel(nom: 'Analyse Financière', filiereParent: 'Comptabilité'),
      MatiereModel(nom: 'Audit', filiereParent: 'Comptabilité'),
    ],
    'Marketing': [
      MatiereModel(nom: 'Marketing Digital', filiereParent: 'Marketing'),
      MatiereModel(nom: 'Communication', filiereParent: 'Marketing'),
      MatiereModel(nom: 'Études de Marché', filiereParent: 'Marketing'),
    ],
    'Systèmes Embarqués': [
      MatiereModel(nom: 'Microcontrôleurs', filiereParent: 'Systèmes Embarqués'),
      MatiereModel(nom: 'IoT', filiereParent: 'Systèmes Embarqués'),
      MatiereModel(nom: 'Électronique', filiereParent: 'Systèmes Embarqués'),
      MatiereModel(nom: 'Temps Réel', filiereParent: 'Systèmes Embarqués'),
    ],
  };

  // Sessions par matière
  final Map<String, List<SessionModel>> _sessions = const {
    'Programmation': [
      SessionModel(periode: '02/2023', matiereParent: 'Programmation'),
      SessionModel(periode: '06/2023', matiereParent: 'Programmation'),
      SessionModel(periode: '02/2024', matiereParent: 'Programmation'),
    ],
    'Base de Données': [
      SessionModel(periode: '02/2023', matiereParent: 'Base de Données'),
      SessionModel(periode: '06/2023', matiereParent: 'Base de Données'),
      SessionModel(periode: '02/2024', matiereParent: 'Base de Données'),
    ],
    'Analyse': [
      SessionModel(periode: '06/2023', matiereParent: 'Analyse'),
      SessionModel(periode: '02/2024', matiereParent: 'Analyse'),
    ],
    'Protocoles': [
      SessionModel(periode: '02/2023', matiereParent: 'Protocoles'),
      SessionModel(periode: '06/2023', matiereParent: 'Protocoles'),
      SessionModel(periode: '02/2024', matiereParent: 'Protocoles'),
    ],
    'Administration': [
      SessionModel(periode: '06/2023', matiereParent: 'Administration'),
      SessionModel(periode: '02/2024', matiereParent: 'Administration'),
    ],
    'Design': [
      SessionModel(periode: '02/2023', matiereParent: 'Design'),
      SessionModel(periode: '06/2023', matiereParent: 'Design'),
    ],
    'Comptabilité Générale': [
      SessionModel(periode: '02/2023', matiereParent: 'Comptabilité Générale'),
      SessionModel(periode: '06/2023', matiereParent: 'Comptabilité Générale'),
      SessionModel(periode: '02/2024', matiereParent: 'Comptabilité Générale'),
    ],
    'Marketing Digital': [
      SessionModel(periode: '06/2023', matiereParent: 'Marketing Digital'),
      SessionModel(periode: '02/2024', matiereParent: 'Marketing Digital'),
    ],
    'Microcontrôleurs': [
      SessionModel(periode: '02/2023', matiereParent: 'Microcontrôleurs'),
      SessionModel(periode: '06/2023', matiereParent: 'Microcontrôleurs'),
    ],
    'Conception': [
      SessionModel(periode: '02/2023', matiereParent: 'Conception'),
      SessionModel(periode: '06/2023', matiereParent: 'Conception'),
      SessionModel(periode: '02/2024', matiereParent: 'Conception'),
    ],
    'Algorithmes': [
      SessionModel(periode: '06/2023', matiereParent: 'Algorithmes'),
      SessionModel(periode: '02/2024', matiereParent: 'Algorithmes'),
    ],
    'Sécurité': [
      SessionModel(periode: '02/2023', matiereParent: 'Sécurité'),
      SessionModel(periode: '06/2023', matiereParent: 'Sécurité'),
    ],
    'Architecture': [
      SessionModel(periode: '06/2023', matiereParent: 'Architecture'),
      SessionModel(periode: '02/2024', matiereParent: 'Architecture'),
    ],
    'Animation': [
      SessionModel(periode: '02/2023', matiereParent: 'Animation'),
      SessionModel(periode: '06/2023', matiereParent: 'Animation'),
    ],
    'Montage': [
      SessionModel(periode: '06/2023', matiereParent: 'Montage'),
      SessionModel(periode: '02/2024', matiereParent: 'Montage'),
    ],
    'Web': [
      SessionModel(periode: '02/2023', matiereParent: 'Web'),
      SessionModel(periode: '06/2023', matiereParent: 'Web'),
      SessionModel(periode: '02/2024', matiereParent: 'Web'),
    ],
    'Analyse Financière': [
      SessionModel(periode: '02/2023', matiereParent: 'Analyse Financière'),
      SessionModel(periode: '06/2023', matiereParent: 'Analyse Financière'),
    ],
    'Audit': [
      SessionModel(periode: '06/2023', matiereParent: 'Audit'),
      SessionModel(periode: '02/2024', matiereParent: 'Audit'),
    ],
    'Communication': [
      SessionModel(periode: '02/2023', matiereParent: 'Communication'),
      SessionModel(periode: '06/2023', matiereParent: 'Communication'),
    ],
    'Études de Marché': [
      SessionModel(periode: '06/2023', matiereParent: 'Études de Marché'),
      SessionModel(periode: '02/2024', matiereParent: 'Études de Marché'),
    ],
    'IoT': [
      SessionModel(periode: '02/2023', matiereParent: 'IoT'),
      SessionModel(periode: '06/2023', matiereParent: 'IoT'),
    ],
    'Électronique': [
      SessionModel(periode: '06/2023', matiereParent: 'Électronique'),
      SessionModel(periode: '02/2024', matiereParent: 'Électronique'),
    ],
    'Temps Réel': [
      SessionModel(periode: '02/2023', matiereParent: 'Temps Réel'),
      SessionModel(periode: '06/2023', matiereParent: 'Temps Réel'),
      SessionModel(periode: '02/2024', matiereParent: 'Temps Réel'),
    ],
  };

  // Cache pour les épreuves générées
  final Map<String, List<EpreuveModel>> _epreuvesCache = {};

  @override
  Future<List<NiveauModel>> getNiveaux() async {
    await _simulateLoading();
    return _niveaux;
  }

  @override
  Future<List<FiliereModel>> getFilieres(String niveauNom) async {
    await _simulateLoading();
    return _filieres[niveauNom] ?? [];
  }

  @override
  Future<List<MatiereModel>> getMatieres(String filiereNom) async {
    await _simulateLoading();
    return _matieres[filiereNom] ?? [];
  }

  @override
  Future<List<SessionModel>> getSessions(String matiereNom) async {
    await _simulateLoading();
    return _sessions[matiereNom] ?? [];
  }

  @override
  Future<List<EpreuveModel>> getEpreuves(
    String sessionPeriode, {
    required String niveau,
    required String filiere,
    required String matiere,
  }) async {
    await _simulateLoading();

    // Créer une clé unique pour le cache
    final cacheKey = '$niveau-$filiere-$matiere-$sessionPeriode';

    // Vérifier si les épreuves sont déjà en cache
    if (_epreuvesCache.containsKey(cacheKey)) {
      return _epreuvesCache[cacheKey]!;
    }

    // Générer des épreuves fictives
    final nombreEpreuves = 2 + (sessionPeriode.hashCode % 3);

    final epreuves = List.generate(
      nombreEpreuves,
      (index) => EpreuveModel(
        id: '${matiere.hashCode}-${sessionPeriode.hashCode}-$index',
        titre: '$matiere - Épreuve ${index + 1}',
        filiere: filiere,
        niveau: niveau,
        matiere: matiere,
        session: sessionPeriode,
        dateAjout: DateTime.now().subtract(Duration(days: 30 + index * 10)),
        taille: '${1 + index}MB',
        pages: 5 + index * 3,
        vues: 15 + index * 7,
        telechargements: 8 + index * 3,
        urlFichier:
            'assets/epreuves/epreuve_${matiere.hashCode}_${index + 1}.pdf',
      ),
    );

    // Mettre en cache
    _epreuvesCache[cacheKey] = epreuves;

    return epreuves;
  }

  @override
  Future<List<EpreuveModel>> searchEpreuves(String query) async {
    await _simulateLoading();

    if (query.isEmpty) return [];

    // Récupérer toutes les épreuves de tous les caches
    final allEpreuves = _epreuvesCache.values.expand((list) => list).toList();

    final lowerCaseQuery = query.toLowerCase();
    return allEpreuves.where((epreuve) {
      return epreuve.titre.toLowerCase().contains(lowerCaseQuery) ||
          epreuve.matiere.toLowerCase().contains(lowerCaseQuery) ||
          epreuve.niveau.toLowerCase().contains(lowerCaseQuery) ||
          epreuve.filiere.toLowerCase().contains(lowerCaseQuery);
    }).toList();
  }

  @override
  Future<EpreuveModel> getEpreuveById(String id) async {
    await _simulateLoading();

    // Chercher dans le cache
    for (final epreuves in _epreuvesCache.values) {
      final found = epreuves.firstWhere(
        (e) => e.id == id,
        orElse: () => throw Exception('Épreuve non trouvée'),
      );
      return found;
    }

    throw Exception('Épreuve non trouvée');
  }

  /// Simule un délai réseau
  Future<void> _simulateLoading() async {
    final random = Random();
    final delay = 300 + random.nextInt(500); // Entre 300ms et 800ms
    await Future.delayed(Duration(milliseconds: delay));
  }
}
