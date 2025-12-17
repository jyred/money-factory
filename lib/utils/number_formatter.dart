/// Utility function to format large numbers
/// Examples: 1,234 -> 1.2K, 1,234,567 -> 1.2M, etc.
String formatMoney(double amount) {
  if (amount < 1000) {
    return amount.toStringAsFixed(0);
  } else if (amount < 1000000) {
    return '${(amount / 1000).toStringAsFixed(1)}K';
  } else if (amount < 1000000000) {
    return '${(amount / 1000000).toStringAsFixed(1)}M';
  } else if (amount < 1000000000000) {
    return '${(amount / 1000000000).toStringAsFixed(1)}B';
  } else if (amount < 1000000000000000) {
    return '${(amount / 1000000000000).toStringAsFixed(1)}T';
  } else if (amount < 1000000000000000000) {
    return '${(amount / 1000000000000000).toStringAsFixed(1)}Q';
  } else {
    return '${(amount / 1000000000000000000).toStringAsFixed(1)}Qi';
  }
}

/// Format money per second
String formatMoneyPerSecond(double amount) {
  return '${formatMoney(amount)}/s';
}
