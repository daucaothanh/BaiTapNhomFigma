import 'package:flutter/material.dart';
import '../design_system/learnsphere_tokens.dart';

// ─────────────────────────────────────────────────────────────────────────────
// LSTextField — Reusable text field component
// ─────────────────────────────────────────────────────────────────────────────

class LSTextField extends StatefulWidget {
  const LSTextField({
    super.key,
    required this.label,
    this.hint,
    this.prefixIcon,
    this.suffixIcon,
    this.controller,
    this.focusNode,
    this.keyboardType,
    this.textInputAction,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.obscureText = false,
    this.autofillHints,
    this.enabled = true,
  });

  final String label;
  final String? hint;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmitted;
  final bool obscureText;
  final Iterable<String>? autofillHints;
  final bool enabled;

  @override
  State<LSTextField> createState() => _LSTextFieldState();
}

class _LSTextFieldState extends State<LSTextField> {
  late FocusNode _focus;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focus = widget.focusNode ?? FocusNode();
    _focus.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    setState(() => _isFocused = _focus.hasFocus);
  }

  @override
  void dispose() {
    if (widget.focusNode == null) _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        borderRadius: LSRadius.lgAll,
        boxShadow: _isFocused ? LSShadows.sm : [],
      ),
      child: TextFormField(
        controller: widget.controller,
        focusNode: _focus,
        keyboardType: widget.keyboardType,
        textInputAction: widget.textInputAction,
        obscureText: widget.obscureText,
        autofillHints: widget.autofillHints,
        enabled: widget.enabled,
        onChanged: widget.onChanged,
        onFieldSubmitted: widget.onSubmitted,
        validator: widget.validator,
        style: LSTypography.bodyMedium.copyWith(
          color: LSColors.textPrimary,
        ),
        decoration: InputDecoration(
          labelText: widget.label,
          hintText: widget.hint,
          prefixIcon: widget.prefixIcon != null
              ? Icon(widget.prefixIcon, size: 20)
              : null,
          suffixIcon: widget.suffixIcon,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// LSPasswordField — Password field with show/hide toggle
// ─────────────────────────────────────────────────────────────────────────────

class LSPasswordField extends StatefulWidget {
  const LSPasswordField({
    super.key,
    this.label = 'Mật khẩu',
    this.hint,
    this.controller,
    this.focusNode,
    this.textInputAction,
    this.validator,
    this.onSubmitted,
  });

  final String label;
  final String? hint;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final String? Function(String?)? validator;
  final void Function(String)? onSubmitted;

  @override
  State<LSPasswordField> createState() => _LSPasswordFieldState();
}

class _LSPasswordFieldState extends State<LSPasswordField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return LSTextField(
      label: widget.label,
      hint: widget.hint,
      controller: widget.controller,
      focusNode: widget.focusNode,
      textInputAction: widget.textInputAction,
      validator: widget.validator,
      onSubmitted: widget.onSubmitted,
      obscureText: _obscure,
      autofillHints: const [AutofillHints.password],
      prefixIcon: Icons.lock_outline_rounded,
      suffixIcon: IconButton(
        icon: Icon(
          _obscure
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined,
          size: 20,
          color: LSColors.neutral400,
        ),
        onPressed: () => setState(() => _obscure = !_obscure),
        splashRadius: 20,
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// LSPrimaryButton — Full-width gradient CTA button
// ─────────────────────────────────────────────────────────────────────────────

class LSPrimaryButton extends StatefulWidget {
  const LSPrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;

  @override
  State<LSPrimaryButton> createState() => _LSPrimaryButtonState();
}

class _LSPrimaryButtonState extends State<LSPrimaryButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      lowerBound: 0.97,
      upperBound: 1.0,
      value: 1.0,
    );
    _scaleAnim = _scaleController;
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  void _onTapDown(_) => _scaleController.reverse();
  void _onTapUp(_) => _scaleController.forward();
  void _onTapCancel() => _scaleController.forward();

  @override
  Widget build(BuildContext context) {
    final bool disabled = widget.onPressed == null || widget.isLoading;
    return GestureDetector(
      onTapDown: disabled ? null : _onTapDown,
      onTapUp: disabled ? null : _onTapUp,
      onTapCancel: disabled ? null : _onTapCancel,
      child: ScaleTransition(
        scale: _scaleAnim,
        child: Container(
          height: 52,
          decoration: BoxDecoration(
            gradient: disabled ? null : LSColors.brandGradient,
            color: disabled ? LSColors.neutral300 : null,
            borderRadius: LSRadius.lgAll,
            boxShadow: disabled ? [] : LSShadows.primaryGlow,
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: LSRadius.lgAll,
              onTap: disabled ? null : widget.onPressed,
              splashColor: Colors.white12,
              highlightColor: Colors.white10,
              child: Center(
                child: widget.isLoading
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: LSColors.textOnPrimary,
                        ),
                      )
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (widget.icon != null) ...[
                            Icon(widget.icon,
                                size: 18, color: LSColors.textOnPrimary),
                            const SizedBox(width: LSSpacing.sm),
                          ],
                          Text(
                            widget.label,
                            style: LSTypography.labelLarge.copyWith(
                              color: LSColors.textOnPrimary,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// LSSocialButton — Google / Apple / Facebook login button
// ─────────────────────────────────────────────────────────────────────────────

class LSSocialButton extends StatelessWidget {
  const LSSocialButton({
    super.key,
    required this.label,
    required this.iconAsset,
    this.onPressed,
  });

  final String label;
  final Widget iconAsset;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: LSColors.surface,
        borderRadius: LSRadius.lgAll,
        border: Border.all(color: LSColors.borderDefault),
        boxShadow: LSShadows.sm,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: LSRadius.lgAll,
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: LSSpacing.lg),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                iconAsset,
                const SizedBox(width: LSSpacing.md),
                Text(
                  label,
                  style: LSTypography.labelLarge.copyWith(
                    color: LSColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// LSDividerWithText — "Hoặc" divider
// ─────────────────────────────────────────────────────────────────────────────

class LSDividerWithText extends StatelessWidget {
  const LSDividerWithText({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Divider(color: LSColors.borderDefault, thickness: 1),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: LSSpacing.md),
          child: Text(
            text,
            style: LSTypography.bodySmall.copyWith(
              color: LSColors.textSecondary,
            ),
          ),
        ),
        const Expanded(
          child: Divider(color: LSColors.borderDefault, thickness: 1),
        ),
      ],
    );
  }
}
