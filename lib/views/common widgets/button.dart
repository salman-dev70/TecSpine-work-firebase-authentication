import 'package:flutter/material.dart';

class SocialAuthButton extends StatelessWidget {
  final String icon;
  final VoidCallback onTap;
  final bool isLoading; // ✅ Loading state add kiya

  const SocialAuthButton({
    Key? key,
    required this.icon,
    required this.onTap,
    this.isLoading = false, // ✅ Default false
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onTap, // ✅ Loading mein tap disable
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          border: Border.all(color: Colors.grey[300]!),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child:
              isLoading
                  ? SizedBox(
                    // ✅ Loading indicator
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                    ),
                  )
                  : Image.asset(icon, width: 24, height: 24), // ✅ Normal icon
        ),
      ),
    );
  }
}
