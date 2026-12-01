import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

class TextFieldWidget extends StatefulWidget {
  final ValueChanged<String>? onCountryCodeChanged;
  final TextEditingController? controller;
  final bool isPassword;
  final bool withCountryCode;
  final String? label;
  final String? hintText;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool readOnly;
  final VoidCallback? onTap;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onFieldSubmitted;
  final AutovalidateMode? autovalidateMode;

  const TextFieldWidget({
    super.key,
    this.label,
    this.hintText,
    this.withCountryCode = false,
    this.isPassword = false,
    this.validator,
    this.controller,
    this.onCountryCodeChanged,
    this.keyboardType,
    this.prefixIcon,
    this.suffixIcon,
    this.readOnly = false,
    this.onTap,
    this.inputFormatters,
    this.textInputAction,
    this.onFieldSubmitted,
    this.autovalidateMode,
  });

  @override
  State<TextFieldWidget> createState() => _TextFieldWidgetState();
}

class _TextFieldWidgetState extends State<TextFieldWidget> {
  final List<CountriesModel> _countries = const [
    CountriesModel(id: 1, code: '+20', nameEn: 'Egypt', nameAr: 'مصر'),
    CountriesModel(id: 2, code: '+966', nameEn: 'Saudi Arabia', nameAr: 'السعودية'),
    CountriesModel(id: 3, code: '+971', nameEn: 'UAE', nameAr: 'الإمارات'),
    CountriesModel(id: 4, code: '+965', nameEn: 'Kuwait', nameAr: 'الكويت'),
  ];
  late String selectCurrentCode;
  bool isHiden = true;

  @override
  void initState() {
    super.initState();
    selectCurrentCode = _countries.first.code;
    widget.onCountryCodeChanged?.call(selectCurrentCode);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 12),
      child: TextFormField(
        controller: widget.controller,
        validator: widget.validator,
        obscureText: widget.isPassword ? isHiden : false,
        keyboardType: widget.keyboardType,
        readOnly: widget.readOnly,
        onTap: widget.onTap,
        inputFormatters: widget.inputFormatters,
        textInputAction: widget.textInputAction,
        onFieldSubmitted: widget.onFieldSubmitted,
        autovalidateMode: widget.autovalidateMode,
        textDirection: widget.withCountryCode ? TextDirection.ltr : null,
        textAlign: widget.withCountryCode ? TextAlign.left : TextAlign.start,
        style: const TextStyle(
          fontSize: 14,
          color: Color(0xFF111111),
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 14,
          ),
          hintText: widget.hintText,
          hintTextDirection: widget.withCountryCode ? TextDirection.ltr : null,
          hintStyle: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w400,
            color: Color(0xFF9CA3AF),
          ),
          prefixIcon: widget.prefixIcon != null
              ? Padding(
                  padding: const EdgeInsetsDirectional.only(start: 14, end: 10),
                  child: widget.prefixIcon,
                )
              : null,
          prefixIconConstraints: const BoxConstraints(
            minWidth: 44,
            minHeight: 24,
          ),
          suffixIcon: widget.isPassword
              ? IconButton(
                  onPressed: () {
                    setState(() {
                      isHiden = !isHiden;
                    });
                  },
                  icon: SvgPicture.asset(
                    isHiden
                        ? 'assets/icons/hide_password.svg'
                        : 'assets/icons/password.svg',
                    width: 20,
                    height: 20,
                  ),
                )
              : widget.withCountryCode
                  ? _buildCountryCodeSuffix()
                  : widget.suffixIcon,
          labelStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: Color(0xff8E8EA9),
          ),
          labelText: (widget.label != null && widget.label!.isNotEmpty)
              ? widget.label
              : null,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFF111111), width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.red),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.red, width: 1.5),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
          ),
        ),
      ),
    );
  }

  Widget _buildCountryCodeSuffix() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 1,
          height: 22,
          color: const Color(0xFFE5E7EB),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selectCurrentCode,
              icon: const SizedBox.shrink(),
              isDense: true,
              items: _countries.map((country) {
                return DropdownMenuItem<String>(
                  value: country.code,
                  child: Text(
                    country.code,
                    textDirection: TextDirection.ltr,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                );
              }).toList(),
              selectedItemBuilder: (context) {
                return _countries.map((country) {
                  return Center(
                    child: Text(
                      country.code,
                      textDirection: TextDirection.ltr,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  );
                }).toList();
              },
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectCurrentCode = value;
                  });
                  widget.onCountryCodeChanged?.call(value);
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}

class CountriesModel {
  final int id;
  final String code;
  final String nameEn;
  final String nameAr;

  const CountriesModel({
    required this.id,
    required this.code,
    required this.nameEn,
    required this.nameAr,
  });
}
