import 'package:flutter/material.dart';

/// Xcode-inspired syntax color scheme
class SyntaxColors {
  // Xcode Dark theme colors
  static const keyword = Color(0xFFFF79C6);     // pink - if, while, return, for
  static const type = Color(0xFF8BE9FD);         // cyan - int, void, bool, class
  static const string = Color(0xFFFF6B6B);       // red - "strings"
  static const number = Color(0xFFD19A66);       // orange - 123, 0.5
  static const function_ = Color(0xFF50FA7B);    // green - function calls
  static const bracket = Color(0xFFFFD700);      // gold - (), {}, []
  static const operator_ = Color(0xFFFF79C6);    // pink - =, +, -, <, >
  static const plain = Color(0xFFE6EDF3);        // white-ish - default
  static const preprocessor = Color(0xFFBD93F9); // purple - #include, import
}

class SyntaxHighlighter {
  static final _keywords = RegExp(
    r'\b(if|else|while|for|do|return|break|continue|switch|case|default|'
    r'new|delete|try|catch|throw|class|struct|enum|typedef|sizeof|'
    r'static|const|final|var|let|def|func|fn|fun|async|await|yield|'
    r'import|export|from|package|public|private|protected|virtual|override|'
    r'null|nil|None|true|false|True|False|this|self|super|void|'
    r'extends|implements|interface|abstract|namespace|using|'
    r'printf|println|print|scanf|cout|cin|endl|main)\b',
  );

  static final _types = RegExp(
    r'\b(int|long|short|float|double|char|bool|boolean|string|String|'
    r'List|Map|Set|Array|Vector|HashMap|TreeMap|ArrayList|LinkedList|'
    r'ListNode|TreeNode|Node|nullptr|NULL|'
    r'auto|unsigned|signed|size_t|uint|int32_t|int64_t|'
    r'Integer|Boolean|Character|Double|Float|Long|Short|Byte|'
    r'Object|Comparable|Iterable|Iterator|Collection|'
    r'dict|list|tuple|set|frozenset|range|type|bytes|'
    r'number|bigint|symbol|undefined|any|never|unknown)\b',
  );

  static final _numbers = RegExp(r'\b\d+\.?\d*[fFdDlL]?\b');

  static final _strings = RegExp(r'''("(?:[^"\\]|\\.)*"|'(?:[^'\\]|\\.)*')''');

  static final _functions = RegExp(r'\b([a-zA-Z_]\w*)\s*\(');

  static final _brackets = RegExp(r'[\(\)\{\}\[\]]');

  static final _operators = RegExp(r'[=+\-*/%<>!&|^~?:]+');

  static final _preprocessor = RegExp(r'^\s*#\w+');

  static List<TextSpan> highlight(String line) {
    if (line.trim().isEmpty) {
      return [TextSpan(text: line, style: const TextStyle(color: SyntaxColors.plain))];
    }

    // Check for preprocessor directives
    if (_preprocessor.hasMatch(line)) {
      return [TextSpan(text: line, style: const TextStyle(color: SyntaxColors.preprocessor))];
    }

    final spans = <TextSpan>[];
    final chars = line.split('');
    int pos = 0;

    while (pos < line.length) {
      bool matched = false;

      // Try string match first
      final strMatch = _strings.matchAsPrefix(line, pos);
      if (strMatch != null) {
        spans.add(TextSpan(
          text: strMatch.group(0),
          style: const TextStyle(color: SyntaxColors.string),
        ));
        pos = strMatch.end;
        matched = true;
        continue;
      }

      // Try number match
      final numMatch = _numbers.matchAsPrefix(line, pos);
      if (numMatch != null && (pos == 0 || !RegExp(r'[a-zA-Z_]').hasMatch(chars[pos - 1]))) {
        spans.add(TextSpan(
          text: numMatch.group(0),
          style: const TextStyle(color: SyntaxColors.number),
        ));
        pos = numMatch.end;
        matched = true;
        continue;
      }

      // Try keyword / type match
      final wordMatch = RegExp(r'[a-zA-Z_]\w*').matchAsPrefix(line, pos);
      if (wordMatch != null) {
        final word = wordMatch.group(0)!;
        Color color = SyntaxColors.plain;

        if (_keywords.hasMatch(word) && _keywords.firstMatch(word)!.group(0) == word) {
          color = SyntaxColors.keyword;
        } else if (_types.hasMatch(word) && _types.firstMatch(word)!.group(0) == word) {
          color = SyntaxColors.type;
        } else {
          // Check if it's a function call
          final afterWord = pos + word.length;
          if (afterWord < line.length && line[afterWord] == '(') {
            color = SyntaxColors.function_;
          }
        }

        spans.add(TextSpan(
          text: word,
          style: TextStyle(color: color),
        ));
        pos = wordMatch.end;
        matched = true;
        continue;
      }

      // Brackets
      if (_brackets.hasMatch(chars[pos])) {
        spans.add(TextSpan(
          text: chars[pos],
          style: const TextStyle(color: SyntaxColors.bracket),
        ));
        pos++;
        matched = true;
        continue;
      }

      // Operators
      final opMatch = _operators.matchAsPrefix(line, pos);
      if (opMatch != null) {
        spans.add(TextSpan(
          text: opMatch.group(0),
          style: const TextStyle(color: SyntaxColors.operator_),
        ));
        pos = opMatch.end;
        matched = true;
        continue;
      }

      // Default: plain character
      if (!matched) {
        spans.add(TextSpan(
          text: chars[pos],
          style: const TextStyle(color: SyntaxColors.plain),
        ));
        pos++;
      }
    }

    return spans;
  }
}
