class UpiParser {
  static Map<String, dynamic>? parse(String text) {
    // Regex for "Paid ₹XX.XX to Merchant"
    final paidRegex = RegExp(
      r"(?:Paid|Sent)\s*(?:INR|₹|Rs\.?)\s*([\d,]+\.?\d*)\s*to\s*(.*)",
      caseSensitive: false,
    );

    // Regex for "Received ₹XX.XX from Sender"
    final receivedRegex = RegExp(
      r"(?:Received)\s*(?:INR|₹|Rs\.?)\s*([\d,]+\.?\d*)\s*from\s*(.*)",
      caseSensitive: false,
    );

    var match = paidRegex.firstMatch(text);
    if (match != null) {
      return {
        'amount':
            double.tryParse(match.group(1)?.replaceAll(',', '') ?? '0') ?? 0.0,
        'title': match.group(2)?.trim() ?? 'Unknown Merchant',
        'type': 'expense',
      };
    }

    match = receivedRegex.firstMatch(text);
    if (match != null) {
      return {
        'amount':
            double.tryParse(match.group(1)?.replaceAll(',', '') ?? '0') ?? 0.0,
        'title': match.group(2)?.trim() ?? 'Unknown Sender',
        'type': 'income',
      };
    }

    return null;
  }
}
