import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Сохраняем новый токен устройства
  Future<void> saveDeviceToken(String token) async {
    if (token.isEmpty) return;

    try {
      await _firestore.collection("devices").doc(token).set({
        "token": token,
        "createdAt": FieldValue.serverTimestamp(),
      });
      print("Device token saved: $token");
    } catch (e) {
      print("Error saving token: $e");
    }
  }

  /// Обновляем токен (например при refresh)
  Future<void> updateDeviceToken(String token) async {
    if (token.isEmpty) return;

    try {
      await _firestore.collection("devices").doc(token).update({
        "token": token,
        "updatedAt": FieldValue.serverTimestamp(),
      });
      print("Device token updated: $token");
    } catch (e) {
      print("Error updating token: $e");
    }
  }

  /// Получить все токены (для тестирования topic или broadcast)
  Future<List<String>> getAllTokens() async {
    final snapshot = await _firestore.collection("devices").get();

    return snapshot.docs.map((doc) => doc.id).toList();
  }
}
