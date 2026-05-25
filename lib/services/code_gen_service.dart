import 'dart:convert';
import 'package:http/http.dart' as http;

class CodeGenService {
  static const _baseUrl = 'https://integrate.api.nvidia.com/v1';
  static const _apiKey = 'YOUR_API_KEY_HERE';
  static const _model = 'google/gemma-2-2b-it';

  static final Map<String, String> _cache = {};

  static Future<String> generateCode({
    required String problemTitle,
    required String language,
    required List<String> algoSteps,
  }) async {
    final cacheKey = '$problemTitle|$language';
    if (_cache.containsKey(cacheKey)) return _cache[cacheKey]!;

    final stepsText = algoSteps.join('\n');

    final prompt = '''Write a complete $language solution for the DSA problem "$problemTitle".

Algorithm steps:
$stepsText

Rules:
- Write ONLY code, no explanations or text before or after the code
- Do NOT include any comments in the code. No single-line or multi-line comments at all
- Use clean, readable variable names
- Include main function with a sample test case that prints the result
- Keep the code clean, minimal, and production-ready
- Language: $language''';

    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/chat/completions'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': _model,
          'messages': [
            {'role': 'user', 'content': prompt}
          ],
          'temperature': 0.2,
          'top_p': 0.7,
          'max_tokens': 1024,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final content =
            data['choices'][0]['message']['content'] as String? ?? '';
        final code = _extractCode(content, language);
        final clean = _stripComments(code, language);
        _cache[cacheKey] = clean;
        return clean;
      } else {
        return '// API Error ${response.statusCode}';
      }
    } catch (e) {
      return '// Network error\n// Check internet connection';
    }
  }

  static String _extractCode(String raw, String language) {
    final patterns = [
      RegExp(r'```\w*\n([\s\S]*?)```'),
      RegExp(r'```([\s\S]*?)```'),
    ];
    for (final pattern in patterns) {
      final match = pattern.firstMatch(raw);
      if (match != null) {
        return match.group(1)?.trim() ?? raw.trim();
      }
    }
    return raw.trim();
  }

  static String _stripComments(String code, String language) {
    final lines = code.split('\n');
    final cleaned = <String>[];
    bool inBlock = false;

    for (var line in lines) {
      if (inBlock) {
        if (line.contains('*/')) {
          inBlock = false;
          final after = line.substring(line.indexOf('*/') + 2).trim();
          if (after.isNotEmpty) cleaned.add(after);
        }
        continue;
      }
      if (line.trimLeft().startsWith('/*')) {
        if (!line.contains('*/')) {
          inBlock = true;
        }
        continue;
      }
      if (line.trimLeft().startsWith('//')) continue;
      if (line.trimLeft().startsWith('#') && !line.trimLeft().startsWith('#include') && !line.trimLeft().startsWith('#!')) continue;

      cleaned.add(line);
    }

    // Remove excessive blank lines
    final result = <String>[];
    int blankCount = 0;
    for (final line in cleaned) {
      if (line.trim().isEmpty) {
        blankCount++;
        if (blankCount <= 1) result.add(line);
      } else {
        blankCount = 0;
        result.add(line);
      }
    }
    return result.join('\n').trim();
  }
}
