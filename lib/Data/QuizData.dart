import 'package:flutter/material.dart';

final List<Map<String, dynamic>> quizQuestions = [
  {
    'type': 'text_choice',
    'question': 'Apa bahasa resmi yang digunakan di negara Jepang?',
    'options': ['Mandarin', 'Jepang', 'Korea', 'Inggris'],
    'answer': 'Jepang',
  },
  {
    'type': 'image_choice',
    'question': 'Bendera dari negara manakah ini?',
    'imageUrl': 'https://images.unsplash.com/photo-1528164344705-475426879e0d?q=80&w=600&auto=format&fit=crop',
    'options': ['Jepang', 'Korea Selatan', 'Thailand', 'Indonesia'],
    'answer': 'Jepang',
  },
  {
    'type': 'true_false',
    'question': 'Gunung Fuji adalah gunung tertinggi di Jepang.',
    'options': ['Benar', 'Salah'],
    'answer': 'Benar',
  },
];