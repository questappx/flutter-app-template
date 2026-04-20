import 'package:flutter_riverpod/flutter_riverpod.dart';

class PairingState {
  const PairingState({this.searching = false, this.partnerName});

  final bool searching;
  final String? partnerName;

  PairingState copyWith({bool? searching, String? partnerName}) {
    return PairingState(
      searching: searching ?? this.searching,
      partnerName: partnerName ?? this.partnerName,
    );
  }
}

class PairingNotifier extends Notifier<PairingState> {
  @override
  PairingState build() => const PairingState();

  Future<void> findPartner() async {
    state = state.copyWith(searching: true);
    await Future<void>.delayed(const Duration(milliseconds: 800));
    state = state.copyWith(searching: false, partnerName: 'Alex Morgan');
  }
}

final pairingNotifierProvider = NotifierProvider<PairingNotifier, PairingState>(
  PairingNotifier.new,
);
