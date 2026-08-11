/// Короткое относительное время для карточек ленты активности.
String formatRelativeTime(DateTime dateTime) {
  final diff = DateTime.now().difference(dateTime);
  if (diff.inMinutes < 1) {
    return 'только что';
  }
  if (diff.inMinutes < 60) {
    return '${diff.inMinutes} мин. назад';
  }
  if (diff.inHours < 24) {
    return '${diff.inHours} ч. назад';
  }
  if (diff.inDays < 7) {
    return '${diff.inDays} дн. назад';
  }
  final day = dateTime.day.toString().padLeft(2, '0');
  final month = dateTime.month.toString().padLeft(2, '0');
  return '$day.$month.${dateTime.year}';
}
