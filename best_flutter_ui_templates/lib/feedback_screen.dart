import 'package:best_flutter_ui_templates/app_theme.dart';
import 'package:flutter/material.dart';

class FeedbackScreen extends StatefulWidget {
  @override
  _FeedbackScreenState createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  int _rating = 0;
  bool _sending = false;

  late AnimationController _animController;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _animController.dispose();
    super.dispose();
  }

  void _sendFeedback() async {
    if (_controller.text.trim().isEmpty || _rating == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Please write feedback & select a rating."),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    setState(() => _sending = true);
    await Future.delayed(const Duration(seconds: 1));

    setState(() => _sending = false);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Thank you!"),
        content: const Text("Your feedback has been submitted successfully."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );

    _controller.clear();
    setState(() => _rating = 0);
  }

  @override
  Widget build(BuildContext context) {
    var brightness = MediaQuery.of(context).platformBrightness;
    bool isLightMode = brightness == Brightness.light;

    return Scaffold(
      backgroundColor: isLightMode
          ? AppTheme.nearlyWhite
          : AppTheme.nearlyBlack,
      appBar: AppBar(
        title: const Text("Feedback"),
        centerTitle: true,
        backgroundColor: isLightMode
            ? AppTheme.nearlyWhite
            : AppTheme.nearlyBlack,
        elevation: 0,
        iconTheme: IconThemeData(
          color: isLightMode ? Colors.black : Colors.white,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        child: FadeTransition(
          opacity: _animController,
          child: Column(
            children: [
              /// Feedback Image
              AnimatedScale(
                scale: 1,
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeOutBack,
                child: Image.asset(
                  'assets/images/feedbackImage.png',
                  height: 220,
                ),
              ),

              const SizedBox(height: 16),

              Text(
                "Your Feedback",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: isLightMode ? Colors.black : Colors.white,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                "Your feedback helps us improve!",
                style: TextStyle(
                  fontSize: 15,
                  color: isLightMode ? Colors.black54 : Colors.white70,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 24),

              /// Rating Stars
              _buildStars(isLightMode),

              const SizedBox(height: 20),

              /// Emoji Reactions
              _buildEmojiReactions(),

              const SizedBox(height: 20),

              /// Feedback Box
              _buildFeedbackBox(),

              const SizedBox(height: 26),

              /// Send Button
              _buildSendButton(isLightMode),
            ],
          ),
        ),
      ),
    );
  }

  /// ⭐ STAR RATING
  Widget _buildStars(bool isLightMode) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        5,
        (i) => GestureDetector(
          onTap: () => setState(() => _rating = i + 1),
          child: Icon(
            Icons.star,
            size: 32,
            color: _rating >= i + 1 ? Colors.amber : Colors.grey,
          ),
        ),
      ),
    );
  }

  /// 😀 EMOJI REACTIONS
  Widget _buildEmojiReactions() {
    List<String> emojis = ["😡", "😕", "😐", "🙂", "😍"];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: emojis
          .map(
            (e) => AnimatedScale(
              scale: 1,
              duration: const Duration(milliseconds: 300),
              child: Text(e, style: const TextStyle(fontSize: 32)),
            ),
          )
          .toList(),
    );
  }

  /// ✍ FEEDBACK BOX
  Widget _buildFeedbackBox() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.4),
            offset: const Offset(2, 4),
            blurRadius: 8,
          ),
        ],
      ),
      child: TextField(
        controller: _controller,
        maxLines: 6,
        cursorColor: Colors.blue,
        style: const TextStyle(fontSize: 16),
        decoration: const InputDecoration(
          hintText: "Write your feedback here...",
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }

  /// 🚀 SEND BUTTON WITH ANIMATION
  Widget _buildSendButton(bool isLightMode) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: 160,
      height: 48,
      decoration: BoxDecoration(
        color: _sending
            ? Colors.grey
            : (isLightMode ? Colors.blue : Colors.white),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            offset: const Offset(3, 3),
            blurRadius: 6,
          ),
        ],
      ),
      child: InkWell(
        onTap: _sending ? null : _sendFeedback,
        child: Center(
          child: _sending
              ? const SizedBox(
                  height: 24,
                  width: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : Text(
                  "Submit",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isLightMode ? Colors.white : Colors.black,
                  ),
                ),
        ),
      ),
    );
  }
}
