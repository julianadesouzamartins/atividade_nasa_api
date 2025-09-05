import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:myapp/data/models/apod_model.dart';

class FirebaseDataSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> saveFavorite(ApodModel apod) async {
    await _firestore.collection('favorites').doc(apod.date).set(apod.toJson());
  }

  Future<List<ApodModel>> getFavorites() async {
    final snapshot = await _firestore.collection('favorites').get();
    return snapshot.docs.map((doc) => ApodModel.fromJson(doc.data())).toList();
  }
}
