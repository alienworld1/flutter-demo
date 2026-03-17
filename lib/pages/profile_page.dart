import 'package:flutter/material.dart';

import '../user_profiles.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late UserProfile _selectedUser = demoUsers.first;

  void _selectUser(UserProfile user) {
    setState(() {
      _selectedUser = user;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Pick a user profile',
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'One profile has an avatar URL, the other does not. That keeps the null safety example visible without extra explanation.',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          _UserSwitcher(
            users: demoUsers,
            selectedUser: _selectedUser,
            onSelected: _selectUser,
          ),
          const SizedBox(height: 24),
          Center(
            child: UserProfileCard(user: _selectedUser),
          ),
        ],
      ),
    );
  }
}

class _UserSwitcher extends StatelessWidget {
  const _UserSwitcher({
    required this.users,
    required this.selectedUser,
    required this.onSelected,
  });

  final List<UserProfile> users;
  final UserProfile selectedUser;
  final ValueChanged<UserProfile> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: users.map((user) {
        final isSelected = user == selectedUser;

        return ChoiceChip(
          label: Text(user.username),
          selected: isSelected,
          onSelected: (_) => onSelected(user),
          avatar: Icon(
            isSelected ? Icons.radio_button_checked : Icons.person_outline,
            size: 18,
          ),
        );
      }).toList(),
    );
  }
}

class UserProfileCard extends StatelessWidget {
  const UserProfileCard({super.key, required this.user});

  final UserProfile user;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final initials = _initialsFor(user.username);

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 420),
      child: Card(
        elevation: 0,
        clipBehavior: Clip.antiAlias,
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            border: Border.all(color: theme.colorScheme.outlineVariant),
            color: theme.colorScheme.surface,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _ProfileAvatar(
                avatarUrl: user.avatarUrl,
                initials: initials,
              ),
              const SizedBox(height: 18),
              Text(
                user.username,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                user.avatarUrl == null
                    ? 'No avatar URL provided, so the fallback avatar is shown.'
                    : 'Avatar URL is present and the image is rendered from the network.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _initialsFor(String username) {
    final parts = username.trim().split(RegExp(r'\s+')).where((part) => part.isNotEmpty).toList();
    if (parts.isEmpty) {
      return '?';
    }

    final initials = parts.take(2).map((part) => part.substring(0, 1).toUpperCase()).join();
    return initials.isEmpty ? '?' : initials;
  }
}

class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar({required this.avatarUrl, required this.initials});

  final String? avatarUrl;
  final String initials;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: 120,
      height: 120,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: theme.colorScheme.primaryContainer,
        ),
        child: ClipOval(
          child: avatarUrl == null
              ? Center(
                  child: Text(
                    initials,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                )
              : Image.network(
                  avatarUrl!,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Center(
                      child: Icon(
                        Icons.person,
                        size: 54,
                        color: theme.colorScheme.onPrimaryContainer,
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
