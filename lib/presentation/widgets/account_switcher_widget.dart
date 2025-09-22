import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/account_switching_provider.dart';
import '../../core/providers/profile_provider.dart';
import '../../core/utils/account_switching_helper.dart';
import '../../core/utils/avatar_utils.dart';

/// Widget that demonstrates account switching functionality
class AccountSwitcherWidget extends ConsumerWidget {
  const AccountSwitcherWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountState = ref.watch(accountSwitchingProvider);
    final currentAccountInfo = ref.watch(currentAccountInfoProvider);
    final profileState = ref.watch(profileProvider);

    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.account_circle, size: 24),
                const SizedBox(width: 8),
                const Text(
                  'Account Management',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                if (accountState.isLoading || accountState.isSwitching)
                  const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
              ],
            ),
            const SizedBox(height: 16),

            // Current Account Info
            if (currentAccountInfo != null) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.blue.shade200),
                ),
                child: Row(
                  children: [
                    AvatarUtils.buildGenderAvatarWithImageAsset(
                      studentName: currentAccountInfo.name,
                      radius: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            currentAccountInfo.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            'Class: ${currentAccountInfo.className}',
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 14,
                            ),
                          ),
                          if (profileState.personalInfo.studentId.isNotEmpty)
                            Text(
                              'ID: ${profileState.personalInfo.studentId}',
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 12,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Account Actions
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ElevatedButton.icon(
                  onPressed: accountState.canSwitchAccounts
                      ? () => AccountSwitchingHelper.showAccountSwitchingDialog(
                          context, ref)
                      : null,
                  icon: const Icon(Icons.swap_horiz, size: 16),
                  label: const Text('Switch Account'),
                ),
                OutlinedButton.icon(
                  onPressed: () =>
                      AccountSwitchingHelper.showDataIntegrityDialog(
                          context, ref),
                  icon: const Icon(Icons.verified_user, size: 16),
                  label: const Text('Data Status'),
                ),
                OutlinedButton.icon(
                  onPressed: () =>
                      AccountSwitchingHelper.handleLogoutWithConfirmation(
                          context, ref),
                  icon: const Icon(Icons.logout, size: 16),
                  label: const Text('Logout'),
                ),
              ],
            ),

            // Error Display
            if (accountState.error != null) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.red.shade200),
                ),
                child: Row(
                  children: [
                    Icon(Icons.error, color: Colors.red.shade600, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        accountState.error!,
                        style: TextStyle(
                          color: Colors.red.shade700,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => ref
                          .read(accountSwitchingProvider.notifier)
                          .clearError(),
                      icon: const Icon(Icons.close, size: 16),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
              ),
            ],

            // Account Statistics
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Account Statistics',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Available Accounts:',
                          style: TextStyle(color: Colors.grey.shade600)),
                      Text('${accountState.availableAccounts.length}'),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Data Integrity:',
                          style: TextStyle(color: Colors.grey.shade600)),
                      Text(
                        accountState.hasCorruptedData
                            ? 'Issues Found'
                            : 'All Good',
                        style: TextStyle(
                          color: accountState.hasCorruptedData
                              ? Colors.orange
                              : Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Simple account selector dropdown
class AccountSelectorDropdown extends ConsumerWidget {
  const AccountSelectorDropdown({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final availableAccounts = ref.watch(availableAccountsProvider);
    final currentAccount = ref.watch(currentAccountNameProvider);
    final isSwitching = ref.watch(isAccountSwitchingProvider);

    if (availableAccounts.isEmpty) {
      return const SizedBox.shrink();
    }

    return DropdownButton<String>(
      value: currentAccount,
      hint: const Text('Select Account'),
      items: availableAccounts.map((account) {
        return DropdownMenuItem<String>(
          value: account.name,
          child: Row(
            children: [
              AvatarUtils.buildGenderAvatarWithImageAsset(
                studentName: account.name,
                radius: 12,
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(account.name),
                  Text(
                    account.className,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }).toList(),
      onChanged: isSwitching
          ? null
          : (String? accountName) {
              if (accountName != null && accountName != currentAccount) {
                AccountSwitchingHelper.switchToAccount(
                    context, ref, accountName);
              }
            },
    );
  }
}
