import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/account_info.dart';
import '../providers/account_switching_provider.dart';
import '../providers/profile_provider.dart';
import 'avatar_utils.dart';

/// Helper class for account switching UI interactions
class AccountSwitchingHelper {
  /// Show account switching dialog
  static Future<void> showAccountSwitchingDialog(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final availableAccounts = ref.read(availableAccountsProvider);
    final currentAccount = ref.read(currentAccountNameProvider);

    if (availableAccounts.isEmpty) {
      _showErrorSnackBar(context, 'No accounts available for switching');
      return;
    }

    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Switch Account'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: availableAccounts.length,
              itemBuilder: (context, index) {
                final account = availableAccounts[index];
                final isCurrentAccount = account.name == currentAccount;
                final isCorrupted = ref
                    .read(accountSwitchingProvider.notifier)
                    .isAccountDataCorrupted(account.name);

                return ListTile(
                  leading: AvatarUtils.buildGenderAvatarWithImageAsset(
                    studentName: account.name,
                    radius: 20,
                  ),
                  title: Text(account.name),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(account.className),
                      if (isCorrupted)
                        const Text(
                          'Data corrupted - will be repaired',
                          style: TextStyle(color: Colors.orange, fontSize: 12),
                        ),
                    ],
                  ),
                  trailing: isCurrentAccount
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : null,
                  onTap: isCurrentAccount
                      ? null
                      : () async {
                          Navigator.of(context).pop();
                          await switchToAccount(context, ref, account.name);
                        },
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
          ],
        );
      },
    );
  }

  /// Switch to a specific account with loading indicator
  static Future<void> switchToAccount(
    BuildContext context,
    WidgetRef ref,
    String accountName,
  ) async {
    // Show loading indicator
    _showLoadingSnackBar(context, 'Switching to $accountName...');

    try {
      // Check if account data is corrupted and repair if needed
      final isCorrupted = ref
          .read(accountSwitchingProvider.notifier)
          .isAccountDataCorrupted(accountName);

      if (isCorrupted) {
        final repairSuccess = await ref
            .read(accountSwitchingProvider.notifier)
            .repairAccountData(accountName);

        if (!repairSuccess) {
          if (context.mounted) {
            _showErrorSnackBar(context, 'Failed to repair account data');
          }
          return;
        }
      }

      // Perform account switch
      final success = await ref
          .read(accountSwitchingProvider.notifier)
          .switchToAccount(accountName);

      if (success) {
        if (context.mounted) {
          _showSuccessSnackBar(context, 'Switched to $accountName');
        }
      } else {
        final error = ref.read(accountSwitchingErrorProvider);
        if (context.mounted) {
          _showErrorSnackBar(context, error ?? 'Failed to switch account');
        }
      }
    } catch (e) {
      if (context.mounted) {
        _showErrorSnackBar(context, 'Error switching account: ${e.toString()}');
      }
    }
  }

  /// Handle logout with confirmation dialog
  static Future<void> handleLogoutWithConfirmation(
    BuildContext context,
    WidgetRef ref, {
    bool forceLogout = false,
  }) async {
    final privacySettings = ref.read(privacySettingsDataProvider);
    final willClearData = privacySettings.clearCacheOnLogout || forceLogout;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(forceLogout ? 'Complete Logout' : 'Logout'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(forceLogout
                  ? 'This will log you out completely and clear all account data.'
                  : 'Are you sure you want to logout?'),
              if (willClearData && !forceLogout) ...[
                const SizedBox(height: 8),
                const Text(
                  'Your privacy settings indicate that cached data will be cleared.',
                  style: TextStyle(fontSize: 12, color: Colors.orange),
                ),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(forceLogout ? 'Complete Logout' : 'Logout'),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      if (context.mounted) {
        _showLoadingSnackBar(context, 'Logging out...');
      }

      final success = await ref
          .read(accountSwitchingProvider.notifier)
          .handleLogout(forceLogout: forceLogout);

      if (success) {
        if (context.mounted) {
          _showSuccessSnackBar(context, 'Logged out successfully');
        }

        // Navigate to login screen if force logout
        if (forceLogout && context.mounted) {
          Navigator.of(context).pushNamedAndRemoveUntil(
            '/login',
            (route) => false,
          );
        }
      } else {
        final error = ref.read(accountSwitchingErrorProvider);
        if (context.mounted) {
          _showErrorSnackBar(context, error ?? 'Failed to logout');
        }
      }
    }
  }

  /// Check and handle app restart
  static Future<bool> handleAppRestart(WidgetRef ref) async {
    try {
      return await ref
          .read(accountSwitchingProvider.notifier)
          .handleAppRestart();
    } catch (e) {
      return false;
    }
  }

  /// Show account data integrity status
  static Future<void> showDataIntegrityDialog(
    BuildContext context,
    WidgetRef ref,
  ) async {
    await ref.read(accountSwitchingProvider.notifier).refreshDataIntegrity();
    final integrity = ref.read(accountDataIntegrityProvider);
    final availableAccounts = ref.read(availableAccountsProvider);

    if (!context.mounted) return;

    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Account Data Integrity'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: availableAccounts.length,
              itemBuilder: (context, index) {
                final account = availableAccounts[index];
                final isValid = integrity[account.name] ?? true;

                return ListTile(
                  leading: Icon(
                    isValid ? Icons.check_circle : Icons.error,
                    color: isValid ? Colors.green : Colors.red,
                  ),
                  title: Text(account.name),
                  subtitle:
                      Text(isValid ? 'Data is valid' : 'Data is corrupted'),
                  trailing: !isValid
                      ? TextButton(
                          onPressed: () async {
                            final success = await ref
                                .read(accountSwitchingProvider.notifier)
                                .repairAccountData(account.name);

                            if (success) {
                              if (context.mounted) {
                                _showSuccessSnackBar(context,
                                    'Data repaired for ${account.name}');
                                Navigator.of(context).pop();
                                showDataIntegrityDialog(context, ref);
                              }
                            } else {
                              if (context.mounted) {
                                _showErrorSnackBar(
                                    context, 'Failed to repair data');
                              }
                            }
                          },
                          child: const Text('Repair'),
                        )
                      : null,
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  /// Helper methods for showing snack bars
  static void _showLoadingSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            const SizedBox(width: 16),
            Text(message),
          ],
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  static void _showSuccessSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 16),
            Text(message),
          ],
        ),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  static void _showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error, color: Colors.white),
            const SizedBox(width: 16),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  /// Get account switching status for UI
  static AccountSwitchingStatus getAccountSwitchingStatus(WidgetRef ref) {
    final state = ref.watch(accountSwitchingProvider);

    return AccountSwitchingStatus(
      currentAccount: state.currentAccountName,
      availableAccounts: state.availableAccounts,
      isLoading: state.isLoading,
      isSwitching: state.isSwitching,
      error: state.error,
      hasCorruptedData: state.accountDataIntegrity.values.contains(false),
    );
  }
}

/// Status class for account switching UI
class AccountSwitchingStatus {
  final String? currentAccount;
  final List<AccountInfo> availableAccounts;
  final bool isLoading;
  final bool isSwitching;
  final String? error;
  final bool hasCorruptedData;

  const AccountSwitchingStatus({
    this.currentAccount,
    this.availableAccounts = const [],
    this.isLoading = false,
    this.isSwitching = false,
    this.error,
    this.hasCorruptedData = false,
  });

  bool get hasMultipleAccounts => availableAccounts.length > 1;
  bool get isAccountSelected => currentAccount != null;
  bool get canSwitchAccounts =>
      hasMultipleAccounts && !isLoading && !isSwitching;
}
