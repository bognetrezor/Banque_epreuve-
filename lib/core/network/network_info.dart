/// Interface pour vérifier la connectivité réseau
abstract class NetworkInfo {
  Future<bool> get isConnected;
}

/// Implémentation mock de NetworkInfo
/// Dans une vraie app, utiliser connectivity_plus package
class NetworkInfoImpl implements NetworkInfo {
  @override
  Future<bool> get isConnected async {
    // Pour l'instant, on suppose toujours connecté
    // TODO: Implémenter avec connectivity_plus
    return true;
  }
}
