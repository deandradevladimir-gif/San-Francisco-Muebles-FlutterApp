import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:http/http.dart' as http;
import 'package:uuid/uuid.dart';
import '../config/supabase_config.dart';

// Servicio para subir imágenes de productos a Supabase Storage.
// Las imágenes se organizan en carpetas por producto: products/<productId>/<uuid>.jpg
//
// Antes se usaba Firebase Storage, pero desde 2024 exige el plan de pago (Blaze);
// Supabase ofrece almacenamiento gratuito sin necesidad de tarjeta.
class StorageService {
  final Uuid _uuid = const Uuid();
  final http.Client _client;

  StorageService({http.Client? client}) : _client = client ?? http.Client();

  // Sube varias imágenes desde archivos (móvil/escritorio) y devuelve sus URLs públicas
  Future<List<String>> uploadProductImages(
    String productId,
    List<File> images,
  ) async {
    final List<String> urls = [];
    for (final File imageFile in images) {
      urls.add(await uploadProductImage(await imageFile.readAsBytes(), productId));
    }
    return urls;
  }

  // Sube una imagen desde bytes (también sirve para web) y devuelve su URL pública
  Future<String> uploadProductImage(
    Uint8List imageBytes,
    String productId,
  ) async {
    final String path = 'products/$productId/${_uuid.v4()}.jpg';
    final Uri uploadUri = Uri.parse(
      '${SupabaseConfig.url}/storage/v1/object/${SupabaseConfig.bucket}/$path',
    );

    final http.Response response = await _client.post(
      uploadUri,
      headers: {
        'apikey': SupabaseConfig.publishableKey,
        'Authorization': 'Bearer ${SupabaseConfig.publishableKey}',
        'Content-Type': 'image/jpeg',
        'x-upsert': 'false',
      },
      body: imageBytes,
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      debugPrint('Error al subir la imagen (${response.statusCode}): ${response.body}');
      throw Exception('No se pudo subir la imagen (código ${response.statusCode}).');
    }

    return publicUrl(path);
  }

  // URL pública de un archivo del bucket
  static String publicUrl(String path) =>
      '${SupabaseConfig.url}/storage/v1/object/public/${SupabaseConfig.bucket}/$path';

  // La clave publicable no tiene permiso para borrar archivos (es intencional:
  // así nadie puede eliminar imágenes con la clave que va dentro de la app).
  // Al quitar una imagen solo se elimina su referencia en Firestore; el archivo
  // queda en el bucket y puede limpiarse desde el panel de Supabase.
  Future<void> deleteImageByUrl(String imageUrl) async {
    debugPrint('Imagen desvinculada del producto (el archivo se conserva): $imageUrl');
  }

  Future<void> deleteProductImages(String productId) async {
    debugPrint('Imágenes del producto $productId desvinculadas (los archivos se conservan).');
  }
}
