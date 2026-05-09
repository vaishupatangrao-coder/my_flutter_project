import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt; // 🚩 STT परत आणले
import '../services/ai_tutor_service.dart';
import '../widgets/tech_background.dart';

class AiTutorScreen extends StatefulWidget {
  const AiTutorScreen({super.key});

  @override
  State<AiTutorScreen> createState() => _AiTutorScreenState();
}

class _AiTutorScreenState extends State<AiTutorScreen> {
  final TextEditingController _msgController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  List<Map<String, dynamic>> _messages = [
    {
      'role': 'ai',
      'text':
          'नमस्ते! मी तुमचा AI शिक्षक आहे. तुम्हाला तंत्रज्ञानाबद्दल काय शिकायचे आहे?',
    },
  ];

  final List<Map<String, dynamic>> _chatHistory = [];
  bool _isLoading = false;

  stt.SpeechToText? _speech;
  bool _isListening = false;

  XFile? _imageFile;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _initAllSafe();
  }

  Future<void> _initAllSafe() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? savedChat = prefs.getString('ai_chat_history');
      if (savedChat != null && mounted) {
        setState(() {
          _messages = List<Map<String, dynamic>>.from(jsonDecode(savedChat));
        });
        _scrollToBottom();
      }

      _speech = stt.SpeechToText();
      await _speech?.initialize();
    } catch (e) {
      debugPrint("Init error: $e");
    }
  }

  Future<void> _saveChatHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('ai_chat_history', jsonEncode(_messages));
  }

  Future<void> _clearChatHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('ai_chat_history');
    setState(() {
      _messages = [
        {
          'role': 'ai',
          'text':
              'नमस्ते! मी तुमचा AI शिक्षक आहे. तुम्हाला तंत्रज्ञानाबद्दल काय शिकायचे आहे?',
        },
      ];
    });
  }

  @override
  void dispose() {
    _msgController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
    }
  }

  Future<void> _pickImage() async {
    final XFile? selected = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
    );
    if (selected != null) {
      setState(() => _imageFile = selected);
    }
  }

  Future<void> _sendMessage() async {
    final text = _msgController.text.trim();
    if (text.isEmpty && _imageFile == null) return;

    final File? imgFile = _imageFile != null ? File(_imageFile!.path) : null;
    String? base64Img;
    String? mimeType;

    if (imgFile != null) {
      try {
        final bytes = await imgFile.readAsBytes();
        base64Img = base64Encode(bytes);
        mimeType = "image/${_imageFile!.path.split('.').last}";
      } catch (e) {
        debugPrint("Image failure: $e");
      }
    }

    _msgController.clear();
    setState(() {
      _messages.add({
        'role': 'user',
        'text': text.isEmpty ? "Sent an image." : text,
        'imagePath': _imageFile?.path,
      });
      _imageFile = null;
      _isLoading = true;
      _isListening = false;
    });
    _saveChatHistory();
    _speech?.stop();
    _scrollToBottom();

    try {
      final response = await AiTutorService.askAi(
        text.isEmpty ? "Explain this image technical concept." : text,
        _chatHistory,
        imageBase64: base64Img,
        mimeType: mimeType,
      );
      if (mounted) {
        setState(() {
          _messages.add({'role': 'ai', 'text': response});
          _isLoading = false;
          _chatHistory.add({'role': 'user', 'text': text});
          _chatHistory.add({'role': 'model', 'text': response});
        });
        _saveChatHistory();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _messages.add({'role': 'ai', 'text': 'Error: $e'});
          _isLoading = false;
        });
      }
    }
    _scrollToBottom();
  }

  void _listen() async {
    if (_speech == null || !(_speech!.isAvailable)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("या प्लॅटफॉर्मवर व्हॉइस चॅट उपलब्ध नाही."),
        ),
      );
      return;
    }

    if (!_isListening) {
      setState(() => _isListening = true);
      _speech!.listen(
        onResult: (val) => setState(() {
          if (val.recognizedWords.isNotEmpty) {
            _msgController.text = val.recognizedWords;
          }
        }),
      );
    } else {
      setState(() => _isListening = false);
      _speech!.stop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('AI Tech Tutor'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep_outlined),
            onPressed: () => _clearChatHistory(),
          ),
        ],
      ),
      body: TechBackground(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 120, 16, 16),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final msg = _messages[index];
                  final isAi = msg['role'] == 'ai';
                  return _buildChatBubble(
                    msg['text'],
                    isAi,
                    imagePath: msg['imagePath'],
                  );
                },
              ),
            ),
            if (_isLoading)
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: CircularProgressIndicator(color: Color(0xFF7AEAFF)),
              ),
            _buildInputArea(),
          ],
        ),
      ),
    );
  }

  Widget _buildChatBubble(String text, bool isAi, {String? imagePath}) {
    return Align(
      alignment: isAi ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(12),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: isAi ? const Color(0xFF1B263B) : const Color(0xFF3282B8),
          borderRadius: BorderRadius.circular(15).copyWith(
            topLeft: isAi ? Radius.zero : null,
            topRight: !isAi ? Radius.zero : null,
          ),
          border: Border.all(
            color: isAi ? const Color(0xFF3282B8) : const Color(0xFFBBE1FA),
            width: 0.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (imagePath != null && File(imagePath).existsSync())
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.file(File(imagePath), fit: BoxFit.cover),
                ),
              ),
            Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontFamily: 'monospace',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF0E2840).withOpacity(0.9),
        border: const Border(
          top: BorderSide(color: Color(0xFF3282B8), width: 0.5),
        ),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_imageFile != null)
              Container(
                margin: const EdgeInsets.only(bottom: 10),
                height: 100,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  image: DecorationImage(
                    image: FileImage(File(_imageFile!.path)),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => setState(() => _imageFile = null),
                  ),
                ),
              ),
            Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF1B263B),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: _pickImage,
                          icon: const Icon(
                            Icons.image_outlined,
                            color: Color(0xFF7AEAFF),
                          ),
                        ),
                        IconButton(
                          onPressed: _listen,
                          icon: Icon(
                            _isListening ? Icons.mic : Icons.mic_none,
                            color: _isListening
                                ? Colors.redAccent
                                : const Color(0xFF7AEAFF),
                          ),
                        ),
                        Expanded(
                          child: TextField(
                            controller: _msgController,
                            style: const TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              hintText: _isListening
                                  ? "मी ऐकतोय..."
                                  : "काहीही विचारा...",
                              hintStyle: const TextStyle(
                                color: Color(0xFF92BEE3),
                                fontFamily: 'monospace',
                              ),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                            ),
                            onSubmitted: (_) => _sendMessage(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: const Color(0xFF7AEAFF),
                  child: IconButton(
                    onPressed: _sendMessage,
                    icon: const Icon(Icons.send, color: Color(0xFF0D1B2A)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
