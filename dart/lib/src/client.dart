import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models.dart';

/// Validation rule for a parameter.
class ValidationRule {
  final String type;
  final bool required;
  final num? min;
  final num? max;
  final int? minLength;
  final int? maxLength;
  final String? format;
  final List<String>? enumValues;

  const ValidationRule({
    required this.type,
    required this.required,
    this.min,
    this.max,
    this.minLength,
    this.maxLength,
    this.format,
    this.enumValues,
  });
}

/// Exception thrown when parameter validation fails.
class UniversitylookupValidationException implements Exception {
  final List<String> errors;

  UniversitylookupValidationException(this.errors);

  @override
  String toString() => 'UniversitylookupValidationException: ${errors.join("; ")}';
}

/// Format validation patterns.
final _formatPatterns = {
  'email': RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$'),
  'url': RegExp(r'^https?://.+'),
  'ip': RegExp(r'^(?:(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.){3}(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)$|^([0-9a-fA-F]{1,4}:){7}[0-9a-fA-F]{1,4}$'),
  'date': RegExp(r'^\d{4}-\d{2}-\d{2}$'),
  'hexColor': RegExp(r'^#?([0-9a-fA-F]{3}|[0-9a-fA-F]{6})$'),
};

/// University Lookup API client.
///
/// For more information, visit: https://apiverve.com/marketplace/universitylookup?utm_source=dart&utm_medium=referral&utm_content=readme
///
/// Parameters:
/// * [name] - University name or words from it; abbreviations such as NYU, UCL or KAIST match too. The best match ranks first: University of Oxford before Oxford Brookes [maxLength: 150]
/// * [domain] - Domain to check, e.g. stanford.edu; subdomains match their institution [maxLength: 253, format: domain]
/// * [email] - Email address to check; its domain is used [maxLength: 320, format: email]
/// * [country] - Country name or two-letter code [maxLength: 60]
/// * [state] - State or province (two-letter code in the US) [maxLength: 60]
/// * [limit] - Maximum universities to return (1-50); free plans get up to 5 [min: 1, max: 50]
class UniversitylookupClient {
  final String apiKey;
  final String baseUrl;
  final http.Client _httpClient;

  /// Validation rules for parameters.
  static final Map<String, ValidationRule> _validationRules = <String, ValidationRule>{
    'name': ValidationRule(type: 'string', required: false, maxLength: 150),
    'domain': ValidationRule(type: 'string', required: false, maxLength: 253, format: 'domain'),
    'email': ValidationRule(type: 'string', required: false, maxLength: 320, format: 'email'),
    'country': ValidationRule(type: 'string', required: false, maxLength: 60),
    'state': ValidationRule(type: 'string', required: false, maxLength: 60),
    'limit': ValidationRule(type: 'integer', required: false, min: 1, max: 50),
  };

  UniversitylookupClient(this.apiKey, {
    this.baseUrl = 'https://api.apiverve.com/v1/universitylookup',
    http.Client? httpClient,
  }) : _httpClient = httpClient ?? http.Client();

  /// Validates parameters against defined rules.
  /// Throws [UniversitylookupValidationException] if validation fails.
  void _validateParams(Map<String, dynamic> params) {
    final errors = <String>[];

    for (final entry in _validationRules.entries) {
      final paramName = entry.key;
      final rule = entry.value;
      final value = params[paramName];

      // Check required
      if (rule.required && (value == null || (value is String && value.isEmpty))) {
        errors.add('Required parameter [$paramName] is missing');
        continue;
      }

      if (value == null) continue;

      // Type-specific validation
      if (rule.type == 'integer' || rule.type == 'number') {
        final numValue = value is num ? value : num.tryParse(value.toString());
        if (numValue == null) {
          errors.add('Parameter [$paramName] must be a valid ${rule.type}');
          continue;
        }
        if (rule.min != null && numValue < rule.min!) {
          errors.add('Parameter [$paramName] must be at least ${rule.min}');
        }
        if (rule.max != null && numValue > rule.max!) {
          errors.add('Parameter [$paramName] must be at most ${rule.max}');
        }
      } else if (rule.type == 'string' && value is String) {
        if (rule.minLength != null && value.length < rule.minLength!) {
          errors.add('Parameter [$paramName] must be at least ${rule.minLength} characters');
        }
        if (rule.maxLength != null && value.length > rule.maxLength!) {
          errors.add('Parameter [$paramName] must be at most ${rule.maxLength} characters');
        }
        if (rule.format != null && _formatPatterns.containsKey(rule.format)) {
          if (!_formatPatterns[rule.format]!.hasMatch(value)) {
            errors.add('Parameter [$paramName] must be a valid ${rule.format}');
          }
        }
      }

      // Enum validation
      if (rule.enumValues != null && rule.enumValues!.isNotEmpty) {
        if (!rule.enumValues!.contains(value.toString())) {
          errors.add('Parameter [$paramName] must be one of: ${rule.enumValues!.join(", ")}');
        }
      }
    }

    if (errors.isNotEmpty) {
      throw UniversitylookupValidationException(errors);
    }
  }

  /// Execute a request to the University Lookup API.
  ///
  /// Parameters are validated before sending the request.
  Future<UniversitylookupResponse> execute(Map<String, dynamic> params) async {
    // Validate parameters
    _validateParams(params);
    if (apiKey.isEmpty) {
      throw UniversitylookupException('API key is required. Get your API key at: https://apiverve.com');
    }

    try {
      final uri = Uri.parse(baseUrl).replace(
        queryParameters: params.map((key, value) => MapEntry(key, value.toString())),
      );

      final response = await _httpClient.get(
        uri,
        headers: {
          'x-api-key': apiKey,
        },
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;
        return UniversitylookupResponse.fromJson(json);
      } else if (response.statusCode == 401) {
        throw UniversitylookupException('Invalid API key');
      } else if (response.statusCode == 404) {
        throw UniversitylookupException('Resource not found');
      } else {
        throw UniversitylookupException('API error: ${response.statusCode}');
      }
    } catch (e) {
      if (e is UniversitylookupException) rethrow;
      throw UniversitylookupException('Request failed: $e');
    }
  }


  /// Close the HTTP client.
  void close() {
    _httpClient.close();
  }
}

/// Exception thrown by the University Lookup API client.
class UniversitylookupException implements Exception {
  final String message;

  UniversitylookupException(this.message);

  @override
  String toString() => 'UniversitylookupException: $message';
}
