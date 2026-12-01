import 'dart:ui';

import 'package:flutter/material.dart';

import '../services/gemini_service.dart';

class ChatMessage {
  final String text;
  final bool isUser;

  ChatMessage({required this.text, required this.isUser});
}

class ChatAiScreen extends StatefulWidget {
  const ChatAiScreen({super.key});

  @override
  State<ChatAiScreen> createState() => _ChatAiScreenState();
}

class _ChatAiScreenState extends State<ChatAiScreen> {
  final GeminiService _geminiService = GeminiService();
  final TextEditingController _pesanController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<ChatMessage> _messages = [
    ChatMessage(
      text: 'Halo! Selamat datang di Asisten Camping Nirankara Outdoor. Mau camping ke mana, berapa orang, dan berapa hari? Aku bantu pilihkan alat yang pas!',
      isUser: false,
    ),
  ];

  bool _isLoading = false;

  @override
  void dispose() {
    _scrollController.dispose();
    _pesanController.dispose();
    super.dispose();
  }

  Future<void> _kirimPesan() async {
    final teks = _pesanController.text.trim();
    if (teks.isEmpty || _isLoading) return;

    setState(() {
      _messages.add(ChatMessage(text: teks, isUser: true));
      _isLoading = true;
      _pesanController.clear();
    });
    _scrollKeBawah();

    final balasanAi = await _geminiService.kirimPesan(teks);

    if (mounted) {
      setState(() {
        _messages.add(ChatMessage(text: balasanAi, isUser: false));
        _isLoading = false;
      });
      _scrollKeBawah();
    }
  }

  void _scrollKeBawah() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F3),
      appBar: AppBar(
        backgroundColor: const Color(0xFF7B904B),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Asisten Camping AI',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text(
              'Powered by Google Gemini',
              style: TextStyle(fontSize: 11, color: Colors.white70),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // Area Daftar Chat (ListView.builder)
          Expanded(
            child: ScrollConfiguration(
              behavior: ScrollConfiguration.of(context).copyWith(
                dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse},
              ),
              child: ListView.builder(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics(),
                ),
                padding: const EdgeInsets.all(16),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final chat = _messages[index];
                  return Align(
                    alignment: chat.isUser
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      constraints: BoxConstraints(
                        maxWidth: MediaQuery.of(context).size.width * 0.78,
                      ),
                      decoration: BoxDecoration(
                        color: chat.isUser
                            ? const Color(0xFF7B904B)
                            : const Color(0xFFE4E9DC),
                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(16),
                          topRight: const Radius.circular(16),
                          bottomLeft: Radius.circular(chat.isUser ? 16 : 4),
                          bottomRight: Radius.circular(chat.isUser ? 4 : 16),
                        ),
                      ),
                      child: SelectableText(
                        chat.text,
                        style: TextStyle(
                          color: chat.isUser
                              ? Colors.white
                              : const Color(0xFF1E2611),
                          fontSize: 14,
                          height: 1.4,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          if (_isLoading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Color(0xFF7B904B),
                    ),
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Asisten sedang menyusun rekomendasi...',
                    style: TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
            ),

          // Input Pesan Bawah
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            color: const Color(0xFF7B904B),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _pesanController,
                    onSubmitted: (_) => _kirimPesan(),
                    decoration: InputDecoration(
                      hintText: 'Tanya rekomendasi alat camping...',
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: Colors.white,
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Color(0xFF7B904B)),
                    onPressed: _kirimPesan,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
