import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sss/Models/productsModel.dart';

final productsProvider = FutureProvider<List<Product>>((ref) async {
  final snapshot = await FirebaseFirestore.instance
      .collection('products')
      .get();

  return snapshot.docs.map((doc) => Product.fromFirestore(doc.data())).toList();
});
