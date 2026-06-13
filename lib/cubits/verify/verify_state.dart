import '../../models/claim_result.dart';
import '../../services/history_service.dart';

abstract class VerifyState {
  final List<HistoryItem> history;

  const VerifyState({required this.history});
}

class VerifyInitial extends VerifyState {
  const VerifyInitial({required super.history});
}

class VerifyLoading extends VerifyState {
  const VerifyLoading({required super.history});
}

class VerifyLoaded extends VerifyState {
  final ClaimResult result;
  final String claim;

  const VerifyLoaded({
    required this.result,
    required this.claim,
    required super.history,
  });
}

class VerifyError extends VerifyState {
  final String message;

  const VerifyError({required this.message, required super.history});
}
