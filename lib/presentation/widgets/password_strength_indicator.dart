import 'package:flutter/material.dart';
import '../../core/utils/validators.dart';
import '../../core/theme/app_colors.dart';

/// Password strength indicator widget
class PasswordStrengthIndicator extends StatelessWidget {
  final String password;

  const PasswordStrengthIndicator({
    super.key,
    required this.password,
  });

  @override
  Widget build(BuildContext context) {
    final strength = Validators.getPasswordStrength(password);
    
    if (password.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: LinearProgressIndicator(
                value: strength.progress,
                backgroundColor: Colors.grey[200],
                valueColor: AlwaysStoppedAnimation<Color>(strength.color),
                minHeight: 4,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              strength.label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: strength.color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          _getPasswordRequirements(password),
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  String _getPasswordRequirements(String password) {
    final requirements = <String>[];
    
    if (password.length < 8) {
      requirements.add('At least 8 characters');
    }
    if (!RegExp(r'[A-Z]').hasMatch(password)) {
      requirements.add('One uppercase letter');
    }
    if (!RegExp(r'[a-z]').hasMatch(password)) {
      requirements.add('One lowercase letter');
    }
    if (!RegExp(r'[0-9]').hasMatch(password)) {
      requirements.add('One number');
    }
    
    if (requirements.isEmpty) {
      return 'Password meets all requirements ✓';
    }
    
    return 'Missing: ${requirements.join(', ')}';
  }
}

