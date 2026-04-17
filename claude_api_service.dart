import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:logger/logger.dart';
import '../models/chat_message_model.dart';
import '../models/user_model.dart';

class ClaudeApiService {
  static const String _baseUrl = 'https://api.anthropic.com/v1/messages';
  static const String _model = 'claude-3-5-sonnet-20241022';
  static const int _maxTokens = 1024;

  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  final Logger _logger = Logger();

  // Store your API key securely — never hardcode in production
  // Load from environment or remote config
  Future<String> get _apiKey async {
    // In production: use Firebase Remote Config or environment variables
    // For dev: store once via flutter_secure_storage
    final stored = await _secureStorage.read(key: 'claude_api_key');
    return stored ?? const String.fromEnvironment('CLAUDE_API_KEY');
  }

  // ── Build system prompt based on user profile ─────────────────────────────
  String _buildSystemPrompt(UserModel user) {
    return '''You are CareerCompass AI, a friendly and knowledgeable career mentor 
for students. You help students navigate their career journey with personalised, 
actionable advice.

User Profile:
- Name: ${user.displayName}
- Level: ${user.levelLabel}
- Career Path: ${user.careerPathLabel}
${user.engineeringBranch != null ? '- Branch: ${user.branchLabel}' : ''}
- Tasks Completed: ${user.tasksCompleted}/${user.totalTasks}
- Days Active: ${user.daysActive}

Guidelines:
1. Always personalise advice based on their level and career path.
2. Be encouraging, concise and practical.
3. Suggest specific resources, courses or actions when relevant.
4. Use bullet points for lists to improve readability.
5. Keep responses under 300 words unless a detailed explanation is needed.
6. If asked about topics unrelated to career guidance, gently redirect.

Respond in a warm, mentor-like tone.''';
  }

  // ── Send message to Claude API ────────────────────────────────────────────
  Future<String> sendMessage({
    required List<ChatMessage> history,
    required String userMessage,
    required UserModel user,
  }) async {
    try {
      final apiKey = await _apiKey;

      // Build messages array (last 20 messages for context)
      final recentHistory = history.length > 20
          ? history.sublist(history.length - 20)
          : history;

      final messages = [
        ...recentHistory
            .where((m) => !m.isLoading)
            .map((m) => m.toAnthropicMessage()),
        {'role': 'user', 'content': userMessage},
      ];

      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {
          'Content-Type': 'application/json',
          'x-api-key': apiKey,
          'anthropic-version': '2023-06-01',
        },
        body: jsonEncode({
          'model': _model,
          'max_tokens': _maxTokens,
          'system': _buildSystemPrompt(user),
          'messages': messages,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final content = data['content'] as List;
        final textBlock = content.firstWhere(
          (b) => b['type'] == 'text',
          orElse: () => {'text': 'Sorry, I could not generate a response.'},
        );
        return textBlock['text'] as String;
      } else {
        _logger.e('Claude API error: ${response.statusCode} ${response.body}');
        return _handleApiError(response.statusCode);
      }
    } catch (e) {
      _logger.e('Network error: $e');
      return 'I\'m having trouble connecting. Please check your internet connection and try again.';
    }
  }

  // ── Generate career roadmap suggestions ───────────────────────────────────
  Future<String> generateRoadmapSuggestion(UserModel user) async {
    try {
      final apiKey = await _apiKey;

      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {
          'Content-Type': 'application/json',
          'x-api-key': apiKey,
          'anthropic-version': '2023-06-01',
        },
        body: jsonEncode({
          'model': _model,
          'max_tokens': 512,
          'messages': [
            {
              'role': 'user',
              'content':
                  'Generate one specific, actionable career tip for a ${user.levelLabel} student '
                      'pursuing ${user.careerPathLabel}. Keep it under 50 words. Be specific and motivating.',
            }
          ],
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['content'][0]['text'] as String;
      }
      return 'Keep working on your roadmap milestones to stay on track!';
    } catch (e) {
      return 'Keep working on your roadmap milestones to stay on track!';
    }
  }

  String _handleApiError(int statusCode) {
    switch (statusCode) {
      case 401:
        return 'API authentication failed. Please check your API key.';
      case 429:
        return 'Rate limit reached. Please wait a moment before sending another message.';
      case 500:
        return 'Our AI service is temporarily unavailable. Please try again shortly.';
      default:
        return 'Something went wrong. Please try again.';
    }
  }
}
