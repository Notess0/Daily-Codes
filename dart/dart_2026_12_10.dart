import 'package:google_generative_ai/google_generative_ai.dart';

void main() async {
  final apiKey = String.fromEnvironment('GOOGLE_API_KEY');
  if (apiKey.isEmpty) {
    print('Error: GOOGLE_API_KEY environment variable not set');
    return;
  }

  final model = GenerativeModel(model: 'gemini-1.5-flash', apiKey: apiKey);
  
  print('Dart Generative AI Example');
  print('==========================\n');
  
  // Simple text generation
  print('1. Simple Text Generation:');
  final prompt1 = 'What is the capital of France?';
  print('Q: $prompt1');
  
  final content1 = [Content.text(prompt1)];
  final response1 = await model.generateContent(content1);
  print('A: ${response1.text}\n');
  
  // Multi-turn conversation
  print('2. Multi-turn Conversation:');
  final chat = model.startChat();
  
  final message1 = 'What is the largest planet in our solar system?';
  print('Q: $message1');
  var response = await chat.sendMessage(Content.text(message1));
  print('A: ${response.text}\n');
  
  final message2 = 'How many moons does it have?';
  print('Q: $message2');
  response = await chat.sendMessage(Content.text(message2));
  print('A: ${response.text}\n');
  
  // List available models
  print('3. Available Models:');
  final models = await model.listModels();
  for (var m in models.take(3)) {
    print('- ${m.name}');
  }
}
