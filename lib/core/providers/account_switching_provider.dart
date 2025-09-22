import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/account_info.dart';
import '../services/account_management_service.dart';

/// State for account switching management
class AccountSwitchingState {
  final String? currentAccountName;
  final List<AccountInfo> availableAccounts;
  final bool isLoading;
  final bool isSwitching;
  final String? error;
  final Map<String, bool> accountDataIntegrity;

  const AccountSwitchingState({
    this.currentAccountName,
    this.availableAccounts = const [],
    this.isLoading = false,
    this.isSwitching = false,
    this.error,
    this.accountDataIntegrity = const {},
  });

  /// Check if account switching is available
  bool get canSwitchAccounts => availableAccounts.length > 1 && !isSwitching;

  /// Check if any account has corrupted data
  bool get hasCorruptedData =>
      accountDataIntegrity.values.any((isValid) => !isValid);

  AccountSwitchingState copyWith({
    String? currentAccountName,
    List<AccountInfo>? availableAccounts,
    bool? isLoading,
    bool? isSwitching,
    String? error,
    Map<String, bool>? accountDataIntegrity,
  }) {
    return AccountSwitchingState(
      currentAccountName: currentAccountName ?? this.currentAccountName,
      availableAccounts: availableAccounts ?? this.availableAccounts,
      isLoading: isLoading ?? this.isLoading,
      isSwitching: isSwitching ?? this.isSwitching,
      error: error,
      accountDataIntegrity: accountDataIntegrity ?? this.accountDataIntegrity,
    );
  }
}

/// Account switching state notifier
class AccountSwitchingNotifier extends StateNotifier<AccountSwitchingState> {
  final Ref _ref;

  AccountSwitchingNotifier(this._ref) : super(const AccountSwitchingState()) {
    // Initialize synchronously with available accounts
    final availableAccounts = AccountDataHelper.getAvailableAccounts();
    state = state.copyWith(availableAccounts: availableAccounts);

    // Initialize async data
    _initialize();
  }

  /// Initialize account switching state
  Future<void> _initialize() async {
    try {
      if (!mounted) return;

      state = state.copyWith(isLoading: true, error: null);

      // Get current account
      final currentAccount =
          await AccountManagementService.getCurrentAccountName();

      // Validate data integrity
      final integrity =
          await AccountManagementService.validateAccountDataIntegrity();

      if (!mounted) return;

      state = state.copyWith(
        currentAccountName: currentAccount,
        accountDataIntegrity: integrity,
        isLoading: false,
      );
    } catch (e) {
      if (!mounted) return;

      state = state.copyWith(
        isLoading: false,
        error: 'Failed to initialize account switching: ${e.toString()}',
      );
    }
  }

  /// Switch to a different account
  Future<bool> switchToAccount(String accountName) async {
    if (state.currentAccountName == accountName) {
      return true; // Already on this account
    }

    try {
      state = state.copyWith(isSwitching: true, error: null);

      // Perform account switch
      final success =
          await AccountManagementService.switchAccount(accountName, _ref);

      if (success) {
        state = state.copyWith(
          currentAccountName: accountName,
          isSwitching: false,
        );
        return true;
      } else {
        state = state.copyWith(
          isSwitching: false,
          error: 'Failed to switch to account: $accountName',
        );
        return false;
      }
    } catch (e) {
      state = state.copyWith(
        isSwitching: false,
        error: 'Error switching account: ${e.toString()}',
      );
      return false;
    }
  }

  /// Handle app restart and restore account state
  Future<bool> handleAppRestart() async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      final success = await AccountManagementService.handleAppRestart(_ref);

      if (success) {
        // Refresh current account info
        final currentAccount =
            await AccountManagementService.getCurrentAccountName();
        state = state.copyWith(
          currentAccountName: currentAccount,
          isLoading: false,
        );
      } else {
        state = state.copyWith(
          currentAccountName: null,
          isLoading: false,
        );
      }

      return success;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to restore account state: ${e.toString()}',
      );
      return false;
    }
  }

  /// Handle logout with data clearing based on privacy settings
  Future<bool> handleLogout({bool forceLogout = false}) async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      final success = await AccountManagementService.handleLogout(_ref,
          forceLogout: forceLogout);

      if (success) {
        if (forceLogout) {
          // Complete logout - clear current account
          state = state.copyWith(
            currentAccountName: null,
            isLoading: false,
          );
        } else {
          // Soft logout - keep account selection
          state = state.copyWith(isLoading: false);
        }
      } else {
        state = state.copyWith(
          isLoading: false,
          error: 'Failed to logout properly',
        );
      }

      return success;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Error during logout: ${e.toString()}',
      );
      return false;
    }
  }

  /// Repair corrupted account data
  Future<bool> repairAccountData(String accountName) async {
    try {
      final success =
          await AccountManagementService.repairAccountData(accountName, _ref);

      if (success) {
        // Refresh data integrity status
        final integrity =
            await AccountManagementService.validateAccountDataIntegrity();
        state = state.copyWith(accountDataIntegrity: integrity);
      }

      return success;
    } catch (e) {
      state = state.copyWith(
        error: 'Failed to repair account data: ${e.toString()}',
      );
      return false;
    }
  }

  /// Get current account info
  AccountInfo? getCurrentAccountInfo() {
    if (state.currentAccountName == null) return null;

    return state.availableAccounts.firstWhere(
      (account) => account.name == state.currentAccountName,
      orElse: () => AccountInfo(
        name: state.currentAccountName!,
        className: 'Unknown',
        avatarUrl: '',
      ),
    );
  }

  /// Check if account data is corrupted
  bool isAccountDataCorrupted(String accountName) {
    return state.accountDataIntegrity[accountName] == false;
  }

  /// Refresh account data integrity
  Future<void> refreshDataIntegrity() async {
    try {
      final integrity =
          await AccountManagementService.validateAccountDataIntegrity();
      state = state.copyWith(accountDataIntegrity: integrity);
    } catch (e) {
      state = state.copyWith(
        error: 'Failed to check data integrity: ${e.toString()}',
      );
    }
  }

  /// Clear error
  void clearError() {
    state = state.copyWith(error: null);
  }

  /// Refresh available accounts
  Future<void> refreshAvailableAccounts() async {
    try {
      final availableAccounts = AccountDataHelper.getAvailableAccounts();
      state = state.copyWith(availableAccounts: availableAccounts);
    } catch (e) {
      state = state.copyWith(
        error: 'Failed to refresh available accounts: ${e.toString()}',
      );
    }
  }
}

/// Account switching provider
final accountSwitchingProvider =
    StateNotifierProvider<AccountSwitchingNotifier, AccountSwitchingState>(
        (ref) {
  return AccountSwitchingNotifier(ref);
});

/// Convenience providers
final currentAccountNameProvider = Provider<String?>((ref) {
  return ref.watch(accountSwitchingProvider).currentAccountName;
});

final availableAccountsProvider = Provider<List<AccountInfo>>((ref) {
  return ref.watch(accountSwitchingProvider).availableAccounts;
});

final isAccountSwitchingProvider = Provider<bool>((ref) {
  return ref.watch(accountSwitchingProvider).isSwitching;
});

final accountSwitchingErrorProvider = Provider<String?>((ref) {
  return ref.watch(accountSwitchingProvider).error;
});

final currentAccountInfoProvider = Provider<AccountInfo?>((ref) {
  return ref.watch(accountSwitchingProvider.notifier).getCurrentAccountInfo();
});

final accountDataIntegrityProvider = Provider<Map<String, bool>>((ref) {
  return ref.watch(accountSwitchingProvider).accountDataIntegrity;
});
