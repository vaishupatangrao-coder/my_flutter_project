/// Debug logging utility for API calls
class ApiLogger {
  static const String _prefix = '🚀 TechInfo API';

  static void logRequest(String endpoint, Map<String, dynamic> data) {
    print('$_prefix | 📤 REQUEST');
    print('  Endpoint: $endpoint');
    print('  Data: $data');
  }

  static void logSuccess(String endpoint, dynamic response) {
    print('$_prefix | ✅ SUCCESS ($endpoint)');
    print('  Response: $response');
  }

  static void logError(String endpoint, dynamic error) {
    print('$_prefix | ❌ ERROR ($endpoint)');
    print('  Error: $error');
  }

  static void logNetworkError(String message) {
    print('$_prefix | 🌐 NETWORK ERROR');
    print('  Message: $message');
  }

  static void logDebug(String message) {
    print('$_prefix | 🐛 DEBUG');
    print('  Message: $message');
  }
}
