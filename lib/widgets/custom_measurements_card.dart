import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'measurement_card.dart';

/// Descriptor for a single custom measurement input field.
class MeasurementFieldData {
  final String label;
  final String hint;
  final String initialValue;
  final ValueChanged<String> onChanged;

  const MeasurementFieldData({
    required this.label,
    required this.hint,
    required this.initialValue,
    required this.onChanged,
  });
}

/// Card containing one or more numeric measurement input rows.
class CustomMeasurementsCard extends StatelessWidget {
  final String title;
  final String unitLabel;
  final List<MeasurementFieldData> fields;

  const CustomMeasurementsCard({
    super.key,
    this.title = 'تخصيص المقاس',
    this.unitLabel = 'سم',
    required this.fields,
  });

  @override
  Widget build(BuildContext context) {
    return MeasurementCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 16),
          for (int i = 0; i < fields.length; i++)
            Padding(
              padding: EdgeInsets.only(bottom: i == fields.length - 1 ? 0 : 16),
              child: _MeasurementInputField(
                field: fields[i],
                unitLabel: unitLabel,
              ),
            ),
        ],
      ),
    );
  }
}

class _MeasurementInputField extends StatefulWidget {
  final MeasurementFieldData field;
  final String unitLabel;

  const _MeasurementInputField({
    required this.field,
    required this.unitLabel,
  });

  @override
  State<_MeasurementInputField> createState() => _MeasurementInputFieldState();
}

class _MeasurementInputFieldState extends State<_MeasurementInputField> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.field.initialValue);
    _focusNode = FocusNode();
  }

  @override
  void didUpdateWidget(covariant _MeasurementInputField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.field.initialValue != _controller.text &&
        !_focusNode.hasFocus) {
      _controller.text = widget.field.initialValue;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              widget.field.label,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: Color(0xFF111827),
              ),
            ),
            Text(
              widget.field.hint,
              style: const TextStyle(
                fontSize: 11.5,
                color: Color(0xFF94A3B8),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => _focusNode.requestFocus(),
          child: Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFF4F5F7),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                SvgPicture.asset(
                  'assets/icons/Icon.svg',
                  width: 16,
                  height: 16,
                  colorFilter: const ColorFilter.mode(
                    Color(0xFF9CA3AF),
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(width: 8),
                IntrinsicWidth(
                  child: TextField(
                    controller: _controller,
                    focusNode: _focusNode,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    onChanged: widget.field.onChanged,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF111827),
                    ),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  widget.unitLabel,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF9CA3AF),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
