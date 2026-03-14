import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sss/Models/brandsModel.dart';

final brandsProvider = FutureProvider<List<Brands>>((ref) async {
  final snapshot = await FirebaseFirestore.instance.collection('brands').get();

  return snapshot.docs.map((doc) => Brands.fromFirestore(doc.data())).toList();
});
