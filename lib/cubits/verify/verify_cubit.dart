import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/api_service.dart';
import '../../services/history_service.dart';
import 'verify_state.dart';

class VerifyCubit extends Cubit<VerifyState> {
  final ApiService _apiService;
  final HistoryService _historyService;

  VerifyCubit({
    required ApiService apiService,
    required HistoryService historyService,
  }) : _apiService = apiService,
       _historyService = historyService,
       super(const VerifyInitial(history: []));

  /// Loads local history items
  Future<void> loadHistory() async {
    final history = await _historyService.getHistory();
    emit(VerifyInitial(history: history));
  }

  /// Verifies a claim using the API, updates local history, and manages Cubit state
  Future<void> verifyClaim(String claim) async {
    if (claim.trim().isEmpty) return;

    final currentHistory = state.history;
    emit(VerifyLoading(history: currentHistory));

    try {
      final result = await _apiService.verifyClaim(claim);

      // Update history locally
      await _historyService.addHistoryItem(claim, result.status, result.score);

      // Reload history list
      final updatedHistory = await _historyService.getHistory();

      emit(VerifyLoaded(result: result, claim: claim, history: updatedHistory));
    } catch (e) {
      emit(
        VerifyError(
          message: e.toString().replaceFirst('Exception: ', ''),
          history: currentHistory,
        ),
      );
    }
  }

  /// Clears search history
  Future<void> clearHistory() async {
    await _historyService.clearHistory();
    emit(VerifyInitial(history: const []));
  }

  /// Resets back to initial state (e.g. going back to search view)
  void reset() {
    emit(VerifyInitial(history: state.history));
  }
}
