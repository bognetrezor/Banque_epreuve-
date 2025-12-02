import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../di/injection_container.dart';
import '../../../../shared/theme/app_colors.dart';
import '../bloc/upload/upload_bloc.dart';
import '../bloc/upload/upload_event.dart';
import '../bloc/upload/upload_state.dart';

/// Page d'ajout d'épreuve avec Clean Architecture + BLoC
/// Réimplémentation complète de l'UI originale
class AddEpreuvePage extends StatelessWidget {
  const AddEpreuvePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<UploadBloc>(),
      child: const AddEpreuvePageContent(),
    );
  }
}

class AddEpreuvePageContent extends StatefulWidget {
  const AddEpreuvePageContent({super.key});

  @override
  State<AddEpreuvePageContent> createState() => _AddEpreuvePageContentState();
}

class _AddEpreuvePageContentState extends State<AddEpreuvePageContent> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedNiveau;
  String? _selectedFiliere;
  String? _matiere;
  String? _selectedSession;

  // Données pour les dropdowns
  final List<String> _niveaux = ['BTS', 'Licence'];
  final List<String> _filieres = [
    'Génie Logiciel',
    'Réseaux',
    'Multimédia',
    'Systèmes Embarqués',
    'Comptabilité',
    'Marketing',
  ];
  final List<String> _sessions = [
    '2020/2021',
    '2021/2022',
    '2022/2023',
    '2023/2024',
    '2024/2025',
    '2025/2026',
  ];

  // Pour stocker temporairement les images en tant que File (pour l'affichage)
  List<File> _displayImages = [];

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UploadBloc, UploadState>(
      listener: (context, state) {
        if (state is UploadSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('✅ ${state.result.message}'),
              backgroundColor: Colors.green,
              duration: const Duration(seconds: 3),
            ),
          );
          Navigator.pop(context);
        } else if (state is UploadError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('❌ ${state.message}'),
              backgroundColor: Colors.red,
            ),
          );
        } else if (state is UploadImagesScanned) {
          // Convertir les Uint8List en File temporaires pour l'affichage
          _convertImagesToFiles(state.images);
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            backgroundColor: AppColors.primary,
            elevation: 0,
            title: const Text(
              'Ajouter une Épreuve',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // En-tête informatif
                  _buildInfoHeader(),
                  const SizedBox(height: 24),

                  // Section Documents
                  _buildDocumentsSection(context, state),
                  const SizedBox(height: 24),

                  // Section Métadonnées
                  _buildMetadataSection(context, state),
                  const SizedBox(height: 32),

                  // Bouton de soumission
                  _buildSubmitButton(context, state),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  /// En-tête informatif
  Widget _buildInfoHeader() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: AppColors.primaryLight,
      child: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Nouvelle Épreuve',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Veuillez scanner ou téléverser une épreuve et renseigner ses métadonnées. L\'épreuve sera ensuite envoyée à l\'administrateur pour validation.',
              style: TextStyle(fontSize: 14, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }

  /// Section Documents
  Widget _buildDocumentsSection(BuildContext context, UploadState state) {
    final isScanning = state is UploadScanning;
    final hasImages =
        state is UploadImagesScanned ||
        state is UploadDraftReady ||
        state is UploadPdfGenerated;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Documents',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 16),

        // Boutons d'action
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: isScanning
                    ? null
                    : () {
                        context.read<UploadBloc>().add(
                          const ScanDocumentRequested(),
                        );
                      },
                icon: const Icon(Icons.camera_alt),
                label: const Text('Scanner ML Kit'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _pickImageFromCamera,
                icon: const Icon(Icons.photo_camera),
                label: const Text('Caméra'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.secondary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Affichage des images scannées
        if (isScanning)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  CircularProgressIndicator(color: AppColors.primary),
                  SizedBox(height: 16),
                  Text('📸 Scan en cours...'),
                ],
              ),
            ),
          ),

        if (hasImages && _displayImages.isNotEmpty) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${_displayImages.length} page(s) scannée(s)',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              Text(
                'Réorganiser par glisser-déposer',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            constraints: const BoxConstraints(maxHeight: 180),
            child: ReorderableListView.builder(
              scrollDirection: Axis.horizontal,
              onReorder: _reorderImages,
              itemCount: _displayImages.length,
              itemBuilder: (context, index) {
                return Container(
                  key: Key('$index'),
                  width: 120,
                  margin: const EdgeInsets.only(right: 8),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.file(
                          _displayImages[index],
                          width: 120,
                          height: 180,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        top: 5,
                        left: 5,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.7),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            'Page ${index + 1}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 5,
                        right: 5,
                        child: GestureDetector(
                          onTap: () => _removeImage(index),
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: AppColors.error,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.2),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.close,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ],
    );
  }

  /// Section Métadonnées
  Widget _buildMetadataSection(BuildContext context, UploadState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Métadonnées',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 16),

        // Niveau académique
        DropdownButtonFormField<String>(
          decoration: InputDecoration(
            labelText: 'Niveau académique',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            prefixIcon: const Icon(Icons.school, color: AppColors.primary),
            filled: true,
            fillColor: Colors.white,
          ),
          value: _selectedNiveau,
          items: _niveaux.map((String niveau) {
            return DropdownMenuItem<String>(value: niveau, child: Text(niveau));
          }).toList(),
          onChanged: (value) {
            setState(() => _selectedNiveau = value);
          },
          validator: (value) =>
              value == null ? 'Veuillez sélectionner un niveau' : null,
        ),
        const SizedBox(height: 16),

        // Filière
        DropdownButtonFormField<String>(
          decoration: InputDecoration(
            labelText: 'Filière',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            prefixIcon: const Icon(Icons.category, color: AppColors.primary),
            filled: true,
            fillColor: Colors.white,
          ),
          value: _selectedFiliere,
          items: _filieres.map((String filiere) {
            return DropdownMenuItem<String>(
              value: filiere,
              child: Text(filiere),
            );
          }).toList(),
          onChanged: (value) {
            setState(() => _selectedFiliere = value);
          },
          validator: (value) =>
              value == null ? 'Veuillez sélectionner une filière' : null,
        ),
        const SizedBox(height: 16),

        // Matière
        TextFormField(
          decoration: InputDecoration(
            labelText: 'Matière',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            prefixIcon: const Icon(Icons.subject, color: AppColors.primary),
            filled: true,
            fillColor: Colors.white,
          ),
          onChanged: (value) {
            setState(() => _matiere = value);
          },
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Veuillez entrer le nom de la matière';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),

        // Session académique
        DropdownButtonFormField<String>(
          decoration: InputDecoration(
            labelText: 'Session académique',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            prefixIcon: const Icon(
              Icons.calendar_today,
              color: AppColors.primary,
            ),
            filled: true,
            fillColor: Colors.white,
          ),
          value: _selectedSession,
          items: _sessions.map((String session) {
            return DropdownMenuItem<String>(
              value: session,
              child: Text(session),
            );
          }).toList(),
          onChanged: (value) {
            setState(() => _selectedSession = value);
          },
          validator: (value) =>
              value == null ? 'Veuillez sélectionner une session' : null,
        ),
      ],
    );
  }

  /// Bouton de soumission
  Widget _buildSubmitButton(BuildContext context, UploadState state) {
    final isUploading = state is UploadUploading;

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isUploading ? null : () => _submitForm(context, state),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: isUploading
            ? const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  ),
                  SizedBox(width: 10),
                  Text('Envoi en cours...'),
                ],
              )
            : const Text(
                'Envoyer pour validation',
                style: TextStyle(fontSize: 16),
              ),
      ),
    );
  }

  /// Convertir les Uint8List en File temporaires pour l'affichage
  Future<void> _convertImagesToFiles(List<Uint8List> images) async {
    final tempDir = Directory.systemTemp;
    _displayImages.clear();

    for (int i = 0; i < images.length; i++) {
      final file = File('${tempDir.path}/scan_$i.jpg');
      await file.writeAsBytes(images[i]);
      _displayImages.add(file);
    }

    setState(() {});
  }

  /// Prendre une photo avec la caméra (fallback)
  Future<void> _pickImageFromCamera() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
      );

      if (image != null) {
        final bytes = await image.readAsBytes();
        // Ajouter l'image à la liste existante
        final currentState = context.read<UploadBloc>().state;
        List<Uint8List> existingImages = [];

        if (currentState is UploadImagesScanned) {
          existingImages = List.from(currentState.images);
        }

        existingImages.add(bytes);
        context.read<UploadBloc>().add(SetScannedImages(existingImages));

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Page scannée avec succès'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur: $e'), backgroundColor: Colors.red),
      );
    }
  }

  /// Réorganiser les images
  void _reorderImages(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) {
        newIndex -= 1;
      }
      final File image = _displayImages.removeAt(oldIndex);
      _displayImages.insert(newIndex, image);
    });

    // Mettre à jour aussi dans le BLoC
    _updateBlocImages();
  }

  /// Supprimer une image
  void _removeImage(int index) {
    setState(() {
      _displayImages.removeAt(index);
    });

    // Mettre à jour aussi dans le BLoC
    _updateBlocImages();
  }

  /// Mettre à jour les images dans le BLoC
  Future<void> _updateBlocImages() async {
    List<Uint8List> updatedImages = [];
    for (final file in _displayImages) {
      final bytes = await file.readAsBytes();
      updatedImages.add(bytes);
    }
    context.read<UploadBloc>().add(SetScannedImages(updatedImages));
  }

  /// Soumettre le formulaire
  void _submitForm(BuildContext context, UploadState state) {
    if (_formKey.currentState!.validate()) {
      // Vérifier qu'on a des images
      if (_displayImages.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Veuillez scanner au moins une page'),
            backgroundColor: Colors.orange,
          ),
        );
        return;
      }

      // Définir les métadonnées
      context.read<UploadBloc>().add(
        SetEpreuveMetadata(
          niveau: _selectedNiveau!,
          filiere: _selectedFiliere!,
          matiere: _matiere!,
          session: _selectedSession!,
        ),
      );

      // Lancer l'upload
      context.read<UploadBloc>().add(const UploadEpreuveRequested());
    }
  }
}
