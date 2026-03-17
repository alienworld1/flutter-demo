class UserProfile {
  const UserProfile({required this.username, this.avatarUrl});

  final String username;
  final String? avatarUrl;
}

const List<UserProfile> demoUsers = [
  UserProfile(
    username: 'Chris Nikhil',
    avatarUrl: 'https://avatars.githubusercontent.com/u/159867896?v=4',
  ),
  UserProfile(
    username: 'Aditya',
  ),
];
