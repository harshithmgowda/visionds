import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/viz_data.dart';
import '../services/code_gen_service.dart';
import '../theme/app_theme.dart';
import '../utils/syntax_highlighter.dart';

class AlgorithmVisualizerScreen extends StatefulWidget {
  final String problemId;
  final String problemName;
  const AlgorithmVisualizerScreen(
      {super.key, required this.problemId, required this.problemName});

  @override
  State<AlgorithmVisualizerScreen> createState() =>
      _AlgorithmVisualizerScreenState();
}

class _AlgorithmVisualizerScreenState extends State<AlgorithmVisualizerScreen> {
  late VizData _data;
  int _stepIndex = 0;
  bool _playing = false;
  double _speed = 1.0;
  Timer? _timer;
  // 0 = array view, 1 = code view
  int _tab = 0;
  // Language for AI code gen
  String _selectedLang = 'C';
  String? _generatedCode;
  bool _isLoadingCode = false;
  static const _languages = ['C', 'C++', 'Java', 'Python', 'JavaScript', 'Dart', 'Go'];

  @override
  void initState() {
    super.initState();
    _data = getVizData(widget.problemId)!;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  VizStep get _step => _data.steps[_stepIndex];
  bool get _isLast => _stepIndex == _data.steps.length - 1;
  bool get _isFirst => _stepIndex == 0;

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(
        Duration(milliseconds: (1200 / _speed).round()), (_) {
      if (_isLast) {
        _togglePlay();
        return;
      }
      setState(() => _stepIndex++);
    });
  }

  void _togglePlay() {
    setState(() => _playing = !_playing);
    if (_playing) {
      _startTimer();
    } else {
      _timer?.cancel();
    }
  }

  void _stepForward() {
    if (!_isLast) setState(() => _stepIndex++);
  }

  void _stepBack() {
    if (!_isFirst) setState(() => _stepIndex--);
  }

  void _reset() {
    _timer?.cancel();
    setState(() {
      _stepIndex = 0;
      _playing = false;
    });
  }

  Color _cellColor(int idx) {
    if (idx == _step.left && idx == _step.right) {
      return const Color(0xFF9B59B6);
    }
    if (idx == _step.left) return AppTheme.primaryBlue;
    if (idx == _step.right) return AppTheme.dangerRed;
    if (_step.highlighted.contains(idx)) {
      return AppTheme.warningOrange.withValues(alpha: 0.7);
    }
    if (_step.isDone) return AppTheme.successGreen.withValues(alpha: 0.6);
    return const Color(0xFF2C3E50);
  }

  @override
  Widget build(BuildContext context) {
    final safePad = MediaQuery.of(context).padding;

    return Scaffold(
      backgroundColor: const Color(0xFF0D1117),
      body: SafeArea(
        child: Column(
          children: [
            // ── Compact top bar ─────────────────────────────
            _buildTopBar(),
            // ── Step progress bar ───────────────────────────
            _buildStepBar(),
            // ── Tab switcher ────────────────────────────────
            _buildTabSwitcher(),
            // ── Main content ────────────────────────────────
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: _tab == 0 ? _buildArrayTab() : _buildCodeTab(),
              ),
            ),
            // ── Description box ─────────────────────────────
            _buildDescription(),
            // ── Bottom controls ─────────────────────────────
            _buildControls(safePad),
          ],
        ),
      ),
    );
  }

  // ─── Top bar (no AppBar, just a row) ──────────────────────────────────────
  Widget _buildTopBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      color: const Color(0xFF161B22),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back_ios_new_rounded,
                color: Colors.white, size: 20),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              widget.problemName,
              style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: _step.isDone
                  ? AppTheme.successGreen.withValues(alpha: 0.2)
                  : AppTheme.primaryBlue.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              _step.isDone
                  ? '✓ Done'
                  : '${_stepIndex + 1}/${_data.steps.length}',
              style: GoogleFonts.poppins(
                  color:
                      _step.isDone ? AppTheme.successGreen : AppTheme.primaryBlue,
                  fontSize: 11,
                  fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Step progress indicator ──────────────────────────────────────────────
  Widget _buildStepBar() {
    final pct = (_stepIndex + 1) / _data.steps.length;
    return Container(
      height: 3,
      color: const Color(0xFF21262D),
      alignment: Alignment.centerLeft,
      child: AnimatedFractionallySizedBox(
        duration: const Duration(milliseconds: 300),
        widthFactor: pct,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [
              AppTheme.primaryBlue,
              _step.isDone ? AppTheme.successGreen : AppTheme.primaryBlue,
            ]),
          ),
        ),
      ),
    );
  }

  // ─── Tab switcher: Array | Code ───────────────────────────────────────────
  Widget _buildTabSwitcher() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: const Color(0xFF0D1117),
      child: Row(
        children: [
          _tabButton(0, Icons.grid_view_rounded, 'Visualize'),
          const SizedBox(width: 8),
          _tabButton(1, Icons.code_rounded, 'Code'),
        ],
      ),
    );
  }

  Widget _tabButton(int index, IconData icon, String label) {
    final active = _tab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _tab = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: active
                ? AppTheme.primaryBlue.withValues(alpha: 0.15)
                : const Color(0xFF161B22),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: active
                  ? AppTheme.primaryBlue.withValues(alpha: 0.5)
                  : const Color(0xFF30363D),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon,
                  color: active ? AppTheme.primaryBlue : AppTheme.secondaryText,
                  size: 16),
              const SizedBox(width: 6),
              Text(label,
                  style: GoogleFonts.poppins(
                      color:
                          active ? AppTheme.primaryBlue : AppTheme.secondaryText,
                      fontSize: 12,
                      fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Array visualization tab ──────────────────────────────────────────────
  Widget _buildArrayTab() {
    return SingleChildScrollView(
      key: const ValueKey('array'),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Column(
        children: [
          const SizedBox(height: 8),
          _data.isLinkedList ? _buildLinkedListViz() : _buildArrayViz(),
          const SizedBox(height: 16),
          _buildLegend(),
          const SizedBox(height: 16),
          // Algo steps
          ...List.generate(_data.algoSteps.length, (i) {
            final active = i == _step.codeLine ~/ 2;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.only(bottom: 4),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: active
                    ? AppTheme.primaryBlue.withValues(alpha: 0.15)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                border: active
                    ? Border.all(
                        color: AppTheme.primaryBlue.withValues(alpha: 0.4))
                    : null,
              ),
              child: Row(
                children: [
                  Icon(
                      active ? Icons.arrow_right_rounded : Icons.circle,
                      color: active
                          ? AppTheme.primaryBlue
                          : AppTheme.secondaryText,
                      size: active ? 18 : 5),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(_data.algoSteps[i],
                        style: GoogleFonts.poppins(
                            color: active
                                ? Colors.white
                                : AppTheme.secondaryText,
                            fontSize: 12,
                            fontWeight:
                                active ? FontWeight.w600 : FontWeight.w400)),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  // ─── Code tab ─────────────────────────────────────────────────────────────
  Widget _buildCodeTab() {
    return Column(
      key: const ValueKey('code'),
      children: [
        // File tab header with language selector
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: const BoxDecoration(
            color: Color(0xFF21262D),
            border: Border(bottom: BorderSide(color: Color(0xFF30363D))),
          ),
          child: Row(
            children: [
              Container(
                  width: 10, height: 10,
                  decoration: const BoxDecoration(
                      color: Color(0xFFFF5F57), shape: BoxShape.circle)),
              const SizedBox(width: 5),
              Container(
                  width: 10, height: 10,
                  decoration: const BoxDecoration(
                      color: Color(0xFFFFBD2E), shape: BoxShape.circle)),
              const SizedBox(width: 5),
              Container(
                  width: 10, height: 10,
                  decoration: const BoxDecoration(
                      color: Color(0xFF28C940), shape: BoxShape.circle)),
              const SizedBox(width: 12),
              Text('algorithm',
                  style: GoogleFonts.jetBrainsMono(
                      color: AppTheme.secondaryText, fontSize: 11)),
              const Spacer(),
              // Language dropdown
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppTheme.primaryBlue.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: AppTheme.primaryBlue.withValues(alpha: 0.3)),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedLang,
                    isDense: true,
                    dropdownColor: const Color(0xFF21262D),
                    style: GoogleFonts.jetBrainsMono(
                        color: AppTheme.primaryBlue, fontSize: 11,
                        fontWeight: FontWeight.w600),
                    icon: const Icon(Icons.expand_more,
                        color: AppTheme.primaryBlue, size: 16),
                    items: _languages.map((lang) => DropdownMenuItem(
                      value: lang,
                      child: Text(lang),
                    )).toList(),
                    onChanged: (val) {
                      if (val != null && val != _selectedLang) {
                        setState(() {
                          _selectedLang = val;
                          _generatedCode = null;
                        });
                        _fetchAICode();
                      }
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
        // Code content
        Expanded(
          child: _isLoadingCode
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(
                        width: 32, height: 32,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: AppTheme.primaryBlue),
                      ),
                      const SizedBox(height: 12),
                      Text('Generating $_selectedLang code...',
                          style: GoogleFonts.poppins(
                              color: AppTheme.secondaryText, fontSize: 12)),
                      const SizedBox(height: 4),
                      Text('Powered by Gemma 2',
                          style: GoogleFonts.poppins(
                              color: AppTheme.secondaryText.withValues(alpha: 0.5),
                              fontSize: 10)),
                    ],
                  ),
                )
              : _generatedCode != null
                  ? _buildAICodeView()
                  : _buildDefaultCodeView(),
        ),
        // Generate button
        if (_generatedCode == null && !_isLoadingCode)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _fetchAICode,
                icon: const Icon(Icons.auto_awesome, size: 16),
                label: Text('Generate $_selectedLang Code with AI',
                    style: GoogleFonts.poppins(
                        fontSize: 12, fontWeight: FontWeight.w600)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryBlue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ),
          ),
      ],
    );
  }

  void _fetchAICode() async {
    setState(() => _isLoadingCode = true);
    final code = await CodeGenService.generateCode(
      problemTitle: widget.problemName,
      language: _selectedLang,
      algoSteps: _data.algoSteps,
    );
    if (mounted) {
      setState(() {
        _generatedCode = code;
        _isLoadingCode = false;
      });
    }
  }

  Widget _buildAICodeView() {
    final lines = _generatedCode!.split('\n');
    return SingleChildScrollView(
      padding: const EdgeInsets.all(10),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: List.generate(lines.length, (i) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 1),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 32,
                    child: Text('${i + 1}',
                        textAlign: TextAlign.right,
                        style: GoogleFonts.jetBrainsMono(
                            color: const Color(0xFF484F58), fontSize: 11,
                            height: 1.5)),
                  ),
                  const SizedBox(width: 10),
                  RichText(
                    text: TextSpan(
                      style: GoogleFonts.jetBrainsMono(
                          fontSize: 12, height: 1.5),
                      children: SyntaxHighlighter.highlight(lines[i]),
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildDefaultCodeView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(_data.codeLines.length, (i) {
          final isActive = i == _step.codeLine;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            margin: const EdgeInsets.only(bottom: 1),
            decoration: BoxDecoration(
              color: isActive
                  ? AppTheme.primaryBlue.withValues(alpha: 0.2)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(4),
              border: isActive
                  ? Border.all(
                      color: AppTheme.primaryBlue.withValues(alpha: 0.5),
                      width: 1)
                  : null,
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 20,
                  child: Text('${i + 1}',
                      style: GoogleFonts.jetBrainsMono(
                          color: isActive
                              ? AppTheme.primaryBlue
                              : const Color(0xFF484F58),
                          fontSize: 11)),
                ),
                if (isActive) ...[
                  const Icon(Icons.arrow_right,
                      color: AppTheme.primaryBlue, size: 14),
                ] else
                  const SizedBox(width: 14),
                Expanded(
                  child: isActive
                      ? Text(_data.codeLines[i],
                          style: GoogleFonts.jetBrainsMono(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600))
                      : RichText(
                          text: TextSpan(
                            style: GoogleFonts.jetBrainsMono(fontSize: 12),
                            children: SyntaxHighlighter.highlight(
                                _data.codeLines[i]),
                          ),
                        ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  // ─── Linked List visualization ────────────────────────────────────────────
  Widget _buildLinkedListViz() {
    final nodeSize = 44.0;
    final arr = _step.array;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Pointer labels row
          Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(arr.length, (i) {
              final isSlow = i == _step.left;
              final isFast = i == _step.right;
              final w = nodeSize + 28; // node + arrow gap
              return SizedBox(
                width: i == arr.length - 1 ? nodeSize : w,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (isSlow && isFast)
                      Text('S/F', style: GoogleFonts.poppins(
                        color: const Color(0xFF9B59B6), fontSize: 10,
                        fontWeight: FontWeight.w700))
                    else if (isSlow)
                      Text('S', style: GoogleFonts.poppins(
                        color: AppTheme.primaryBlue, fontSize: 10,
                        fontWeight: FontWeight.w700))
                    else if (isFast)
                      Text('F', style: GoogleFonts.poppins(
                        color: AppTheme.dangerRed, fontSize: 10,
                        fontWeight: FontWeight.w700))
                    else
                      const SizedBox(height: 15),
                    if (isSlow || isFast)
                      Icon(Icons.arrow_drop_down,
                        color: isSlow && isFast
                          ? const Color(0xFF9B59B6)
                          : isSlow ? AppTheme.primaryBlue : AppTheme.dangerRed,
                        size: 16)
                    else
                      const SizedBox(height: 16),
                  ],
                ),
              );
            }),
          ),
          // Nodes + arrows row
          Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: List.generate(arr.length * 2 - 1, (idx) {
              if (idx.isOdd) {
                // Arrow between nodes
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Icon(Icons.arrow_forward_rounded,
                    color: AppTheme.secondaryText.withValues(alpha: 0.6),
                    size: 18),
                );
              }
              final i = idx ~/ 2;
              final isSlow = i == _step.left;
              final isFast = i == _step.right;
              final isHighlighted = _step.highlighted.contains(i);
              final isDone = _step.isDone && isHighlighted;

              Color borderColor = Colors.transparent;
              if (isSlow && isFast) borderColor = const Color(0xFF9B59B6);
              else if (isSlow) borderColor = AppTheme.primaryBlue;
              else if (isFast) borderColor = AppTheme.dangerRed;

              Color bgColor;
              if (isDone) {
                bgColor = AppTheme.successGreen.withValues(alpha: 0.4);
              } else if (_step.isSwap && (isSlow || isFast)) {
                bgColor = const Color(0xFF9B59B6).withValues(alpha: 0.4);
              } else if (isHighlighted) {
                bgColor = AppTheme.primaryBlue.withValues(alpha: 0.3);
              } else {
                bgColor = const Color(0xFF21262D);
              }

              return AnimatedScale(
                scale: _step.isSwap && (isSlow || isFast) ? 1.15 : 1.0,
                duration: const Duration(milliseconds: 300),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: nodeSize,
                  height: nodeSize,
                  decoration: BoxDecoration(
                    color: bgColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: borderColor,
                      width: (isSlow || isFast) ? 2.5 : 1.5),
                    boxShadow: (isSlow || isFast) ? [
                      BoxShadow(
                        color: borderColor.withValues(alpha: 0.4),
                        blurRadius: 10, offset: const Offset(0, 2))
                    ] : null,
                  ),
                  child: Center(
                    child: Text('${arr[i]}',
                      style: GoogleFonts.jetBrainsMono(
                        color: Colors.white, fontSize: 16,
                        fontWeight: FontWeight.w700)),
                  ),
                ),
              );
            }),
          ),
          // Cycle arrow (if applicable)
          if (_data.cycleAt != null) ...[
            const SizedBox(height: 4),
            _buildCycleArrow(arr.length, _data.cycleAt!),
          ],
          // Index labels
          const SizedBox(height: 4),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(arr.length, (i) {
              final w = nodeSize + 28;
              return SizedBox(
                width: i == arr.length - 1 ? nodeSize : w,
                child: Center(
                  child: Text('$i', style: GoogleFonts.jetBrainsMono(
                    color: AppTheme.secondaryText, fontSize: 9)),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildCycleArrow(int length, int cycleTarget) {
    // Calculate approximate width for the cycle arrow
    final nodeW = 44.0 + 28.0;
    final startX = (length - 1) * nodeW + 22.0; // last node center
    final endX = cycleTarget * nodeW + 22.0; // target node center
    final arrowWidth = (startX - endX).abs().clamp(60.0, 600.0);

    return SizedBox(
      width: (length - 1) * nodeW + 44,
      height: 24,
      child: CustomPaint(
        painter: _CycleArrowPainter(
          startNodeIndex: length - 1,
          endNodeIndex: cycleTarget,
          totalNodes: length,
          nodeWidth: nodeW,
        ),
      ),
    );
  }

  // ─── Array boxes ──────────────────────────────────────────────────────────
  Widget _buildArrayViz() {
    final screenW = MediaQuery.of(context).size.width;
    final cellSize = ((screenW - 48) / _step.array.length).clamp(36.0, 54.0);
    final fontSize = cellSize > 44 ? 18.0 : 14.0;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: List.generate(_step.array.length, (i) {
        final isLeft = i == _step.left;
        final isRight = i == _step.right;
        final color = _cellColor(i);
        final isSwapping = _step.isSwap && (isLeft || isRight);

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: cellSize > 44 ? 4 : 2),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Pointer label
              if (isLeft && isRight)
                Text('L/R',
                    style: GoogleFonts.poppins(
                        color: const Color(0xFF9B59B6),
                        fontSize: 10,
                        fontWeight: FontWeight.w700))
              else if (isLeft)
                Text('L',
                    style: GoogleFonts.poppins(
                        color: AppTheme.primaryBlue,
                        fontSize: 10,
                        fontWeight: FontWeight.w700))
              else if (isRight)
                Text('R',
                    style: GoogleFonts.poppins(
                        color: AppTheme.dangerRed,
                        fontSize: 10,
                        fontWeight: FontWeight.w700))
              else
                const SizedBox(height: 15),
              // Arrow
              if (isLeft || isRight)
                Icon(Icons.arrow_drop_down,
                    color: isLeft ? AppTheme.primaryBlue : AppTheme.dangerRed,
                    size: 16)
              else
                const SizedBox(height: 16),
              // Cell
              AnimatedScale(
                scale: isSwapping ? 1.12 : 1.0,
                duration: const Duration(milliseconds: 300),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: cellSize,
                  height: cellSize,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(cellSize > 44 ? 10 : 8),
                    border: Border.all(
                        color: isLeft
                            ? AppTheme.primaryBlue
                            : isRight
                                ? AppTheme.dangerRed
                                : Colors.transparent,
                        width: 2),
                    boxShadow: (isLeft || isRight)
                        ? [
                            BoxShadow(
                                color: color.withValues(alpha: 0.5),
                                blurRadius: 10,
                                offset: const Offset(0, 3))
                          ]
                        : null,
                  ),
                  child: Center(
                    child: Text('${_step.array[i]}',
                        style: GoogleFonts.jetBrainsMono(
                            color: Colors.white,
                            fontSize: fontSize,
                            fontWeight: FontWeight.w700)),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text('[$i]',
                  style: GoogleFonts.jetBrainsMono(
                      color: AppTheme.secondaryText, fontSize: 9)),
            ],
          ),
        );
      }),
    ),
    );
  }

  Widget _buildLegend() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _legendDot(AppTheme.primaryBlue, _data.isLinkedList ? 'Slow' : 'L'),
        const SizedBox(width: 12),
        _legendDot(AppTheme.dangerRed, _data.isLinkedList ? 'Fast' : 'R'),
        const SizedBox(width: 12),
        _legendDot(AppTheme.successGreen.withValues(alpha: 0.6), 'Done'),
      ],
    );
  }

  Widget _legendDot(Color c, String label) {
    return Row(children: [
      Container(
          width: 10,
          height: 10,
          decoration:
              BoxDecoration(color: c, borderRadius: BorderRadius.circular(3))),
      const SizedBox(width: 4),
      Text(label,
          style: GoogleFonts.poppins(
              color: AppTheme.secondaryText, fontSize: 10)),
    ]);
  }

  // ─── Description ──────────────────────────────────────────────────────────
  Widget _buildDescription() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF161B22),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
            color: _step.isDone
                ? AppTheme.successGreen.withValues(alpha: 0.4)
                : AppTheme.primaryBlue.withValues(alpha: 0.3)),
      ),
      child: Text(_step.description,
          style: GoogleFonts.poppins(
              color: Colors.white, fontSize: 12, height: 1.5),
          textAlign: TextAlign.center),
    );
  }

  // ─── Bottom controls ──────────────────────────────────────────────────────
  Widget _buildControls(EdgeInsets safePad) {
    return Container(
      padding: EdgeInsets.fromLTRB(12, 8, 12, safePad.bottom > 0 ? 4 : 8),
      decoration: const BoxDecoration(
        color: Color(0xFF161B22),
        border: Border(top: BorderSide(color: Color(0xFF30363D))),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Playback row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _ctrlBtn(Icons.skip_previous_rounded, _reset),
              const SizedBox(width: 8),
              _ctrlBtn(
                  Icons.arrow_back_ios_rounded, _isFirst ? null : _stepBack),
              const SizedBox(width: 8),
              // Play/pause
              GestureDetector(
                onTap: _togglePlay,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 48,
                  height: 36,
                  decoration: BoxDecoration(
                    color: _playing
                        ? AppTheme.warningOrange
                        : AppTheme.primaryBlue,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                          color: (_playing
                                  ? AppTheme.warningOrange
                                  : AppTheme.primaryBlue)
                              .withValues(alpha: 0.4),
                          blurRadius: 8)
                    ],
                  ),
                  child: Icon(
                      _playing
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                      color: Colors.white,
                      size: 22),
                ),
              ),
              const SizedBox(width: 8),
              _ctrlBtn(Icons.arrow_forward_ios_rounded,
                  _isLast ? null : _stepForward),
              const SizedBox(width: 8),
              // Step counter
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF21262D),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFF30363D)),
                ),
                child: Text(
                    '${_stepIndex + 1}/${_data.steps.length}',
                    style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: 6),
          // Speed row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Speed',
                  style: GoogleFonts.poppins(
                      color: AppTheme.secondaryText, fontSize: 11)),
              SizedBox(
                width: 140,
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    thumbColor: AppTheme.primaryBlue,
                    activeTrackColor: AppTheme.primaryBlue,
                    inactiveTrackColor: const Color(0xFF30363D),
                    thumbShape:
                        const RoundSliderThumbShape(enabledThumbRadius: 6),
                    trackHeight: 3,
                  ),
                  child: Slider(
                    value: _speed,
                    min: 0.5,
                    max: 3.0,
                    divisions: 5,
                    onChanged: (v) {
                      setState(() => _speed = v);
                      if (_playing) _startTimer();
                    },
                  ),
                ),
              ),
              Text('${_speed.toStringAsFixed(1)}x',
                  style: GoogleFonts.poppins(
                      color: AppTheme.primaryBlue,
                      fontSize: 11,
                      fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _ctrlBtn(IconData icon, VoidCallback? onTap) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: onTap != null
              ? const Color(0xFF21262D)
              : const Color(0xFF161B22),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFF30363D)),
        ),
        child: Icon(icon,
            color: onTap != null ? Colors.white : AppTheme.secondaryText,
            size: 16),
      ),
    );
  }
}

// ─── Cycle Arrow Painter ─────────────────────────────────────────────────────
class _CycleArrowPainter extends CustomPainter {
  final int startNodeIndex;
  final int endNodeIndex;
  final int totalNodes;
  final double nodeWidth;

  _CycleArrowPainter({
    required this.startNodeIndex,
    required this.endNodeIndex,
    required this.totalNodes,
    required this.nodeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFF6B6B).withAlpha(180)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final startX = startNodeIndex * nodeWidth + 22;
    final endX = endNodeIndex * nodeWidth + 22;

    final path = Path();
    path.moveTo(startX, 0);
    path.quadraticBezierTo(
      (startX + endX) / 2, 22, // curve down
      endX, 0,
    );
    canvas.drawPath(path, paint);

    // Arrowhead
    final arrowPaint = Paint()
      ..color = const Color(0xFFFF6B6B).withAlpha(180)
      ..strokeWidth = 2
      ..style = PaintingStyle.fill;
    final arrowPath = Path();
    arrowPath.moveTo(endX - 5, 5);
    arrowPath.lineTo(endX, 0);
    arrowPath.lineTo(endX + 5, 5);
    arrowPath.close();
    canvas.drawPath(arrowPath, arrowPaint);

    // "cycle" label
    final textPainter = TextPainter(
      text: TextSpan(
        text: '↻ cycle',
        style: TextStyle(
          color: const Color(0xFFFF6B6B).withAlpha(180),
          fontSize: 8,
          fontWeight: FontWeight.w600,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(canvas, Offset((startX + endX) / 2 - 14, 10));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
