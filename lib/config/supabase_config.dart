// Configuración de Supabase Storage, donde se guardan las imágenes de productos.
// La clave publicable está pensada para ir dentro de la app: el bucket solo
// permite leer y subir archivos con ella, nunca borrarlos ni modificarlos.
class SupabaseConfig {
  static const String url = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://qjzwimfxlrwmrsrvtvqi.supabase.co',
  );
  static const String publishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
    defaultValue: 'sb_publishable_-XVnD30_CHDlFPmPfskq5Q_yck9-QKr',
  );
  static const String bucket = 'sfm-images';
}
