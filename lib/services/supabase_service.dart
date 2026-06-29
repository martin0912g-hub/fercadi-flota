import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static final _client = Supabase.instance.client;

  static Future<List<Map<String, dynamic>>> getFlotaRiders(String jefeId) async {
    try {
      final data = await _client
          .from('flota_members')
          .select()
          .eq('jefe_id', jefeId);
      return List<Map<String, dynamic>>.from(data);
    } catch (_) { return []; }
  }

  static Future<Map<String, Map<String, dynamic>>> getRiderLocations(
      List<String> riderIds) async {
    if (riderIds.isEmpty) return {};
    try {
      final data = await _client
          .from('rider_locations')
          .select()
          .inFilter('rider_id', riderIds);
      return {
        for (final r in (data as List))
          r['rider_id'] as String: r as Map<String, dynamic>
      };
    } catch (_) { return {}; }
  }

  static Future<List<Map<String, dynamic>>> getRiderOrdersToday(
      String riderId) async {
    try {
      final today = DateTime.now();
      final start = DateTime(today.year, today.month, today.day).toUtc().toIso8601String();
      final data = await _client
          .from('orders')
          .select('id, total, delivery_fee, status, created_at')
          .eq('repartidor_id', riderId)
          .gte('created_at', start)
          .order('created_at', ascending: false);
      return List<Map<String, dynamic>>.from(data);
    } catch (_) { return []; }
  }

  static Future<Map<String, dynamic>?> getRiderActiveOrder(String riderId) async {
    try {
      final data = await _client
          .from('orders')
          .select('id, status, address, restaurant_id')
          .eq('repartidor_id', riderId)
          .inFilter('status', ['accepted', 'delivering'])
          .maybeSingle();
      return data;
    } catch (_) { return null; }
  }
}
