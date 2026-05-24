import '../models/moneda.dart';
import '../models/cambio_moneda.dart';
import '../services/moneda_service.dart';

class MonedaController {
  final MonedaService _monedaService = MonedaService();

  List<Moneda> monedas = [];
  List<CambioMoneda> cambios = [];

  bool isLoading = false;
  String? errorMessage;

  Future<void> cargarMonedas(String token) async {
    try {
      isLoading = true;
      errorMessage = null;

      monedas = await _monedaService.listarMonedas(token);
    } catch (e) {
      errorMessage = 'No se pudieron cargar las monedas';
    } finally {
      isLoading = false;
    }
  }

  Future<void> consultarCambios({
    required String token,
    required int monedaId,
    required String fechaInicio,
    required String fechaFin,
  }) async {
    try {
      isLoading = true;
      errorMessage = null;

      cambios = await _monedaService.listarPorPeriodo(
        token: token,
        monedaId: monedaId,
        fechaInicio: fechaInicio,
        fechaFin: fechaFin,
      );
    } catch (e) {
      errorMessage = 'No se pudieron consultar los cambios';
    } finally {
      isLoading = false;
    }
  }
}