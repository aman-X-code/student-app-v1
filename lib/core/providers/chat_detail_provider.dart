// lib/core/providers/chat_detail_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/message_model.dart';

// In a real app, you might pass a chat ID to this provider
final chatDetailProvider = Provider<List<Message>>((ref) {
  // Enhanced mock data with diverse message types for client showcase
  return [
    // Text message
    const Message(
      id: '1',
      sender: 'Mrs. Smith',
      message:
          'Good morning everyone! Please remember that the math homework is due tomorrow. Make sure to complete exercises 1-15 from chapter 3.',
      time: '9:30 AM',
      date: 'Today',
      type: 'text',
    ),

    // Document message
    const Message(
      id: '2',
      sender: 'Mrs. Smith',
      message: 'Math solution guide attached',
      time: '9:32 AM',
      date: 'Today',
      type: 'document',
      attachments: [
        MessageAttachment(
          id: 'doc1',
          type: 'document',
          url: 'https://example.com/math_solutions.pdf',
          fileName: 'Math_Solutions_Ch3.pdf',
          fileSize: 2048576, // 2MB
        ),
      ],
    ),

    // Single image message
    const Message(
      id: '3',
      sender: 'Dr. Johnson',
      message: 'Lab setup for today\'s experiment',
      time: '10:15 AM',
      date: 'Today',
      type: 'image',
      attachments: [
        MessageAttachment(
          id: 'img1',
          type: 'image',
          url:
              'https://images.unsplash.com/photo-1532094349884-543bc11b234d?w=400',
          width: 400,
          height: 300,
        ),
      ],
    ),

    // Multiple images (2 photos) - like WhatsApp
    const Message(
      id: '4',
      sender: 'Admin',
      message: 'School event photos',
      time: '11:20 AM',
      date: 'Today',
      type: 'image',
      attachments: [
        MessageAttachment(
          id: 'img2',
          type: 'image',
          url:
              'https://wpc.sched.com/wp-content/uploads/2024/10/school-event-ideas-1200x800.webp?w=400',
          width: 400,
          height: 300,
        ),
        MessageAttachment(
          id: 'img3',
          type: 'image',
          url:
              'https://images.unsplash.com/photo-1580582932707-520aed937b7b?w=400',
          width: 400,
          height: 300,
        ),
      ],
    ),

    // Multiple images (4+ photos) - like WhatsApp grid
    const Message(
      id: '5',
      sender: 'Mrs. Smith',
      message: 'Field trip memories! 📸',
      time: '12:30 PM',
      date: 'Today',
      type: 'image',
      attachments: [
        MessageAttachment(
          id: 'img4',
          type: 'image',
          url:
              'https://prattcenter.org/wp-content/uploads/2013/01/250653_448656658487212_1094794465_n-600x450.jpg?w=400',
          width: 400,
          height: 300,
        ),
        MessageAttachment(
          id: 'img5',
          type: 'image',
          url:
              'https://images.unsplash.com/photo-1509062522246-3755977927d7?w=400',
          width: 400,
          height: 300,
        ),
        MessageAttachment(
          id: 'img6',
          type: 'image',
          url:
              'https://images.unsplash.com/photo-1427504494785-3a9ca7044f45?w=400',
          width: 400,
          height: 300,
        ),
        MessageAttachment(
          id: 'img7',
          type: 'image',
          url:
              'https://images.unsplash.com/photo-1503676260728-1c00da094a0b?w=400',
          width: 400,
          height: 300,
        ),
        MessageAttachment(
          id: 'img8',
          type: 'image',
          url:
              'https://images.unsplash.com/photo-1497486751825-1233686d5d80?w=400',
          width: 400,
          height: 300,
        ),
        MessageAttachment(
          id: 'img9',
          type: 'image',
          url:
              'https://images.unsplash.com/photo-1524178232363-1fb2b075b655?w=400',
          width: 400,
          height: 300,
        ),
      ],
    ),

    // Audio message
    const Message(
      id: '6',
      sender: 'Dr. Johnson',
      message: '',
      time: '1:45 PM',
      date: 'Today',
      type: 'audio',
      attachments: [
        MessageAttachment(
          id: 'audio1',
          type: 'audio',
          url: 'https://example.com/audio_note.mp3',
          duration: '0:45',
          fileSize: 512000, // 500KB
        ),
      ],
    ),

    // Video message
    const Message(
      id: '7',
      sender: 'Mrs. Smith',
      message: 'Quadratic equations explanation',
      time: '2:15 PM',
      date: 'Today',
      type: 'video',
      attachments: [
        MessageAttachment(
          id: 'video1',
          type: 'video',
          url: 'https://example.com/math_video.mp4',
          thumbnail:
              'https://images.unsplash.com/photo-1635070041078-e363dbe005cb?w=300',
          duration: '5:23',
          fileSize: 15728640, // 15MB
          width: 640,
          height: 480,
        ),
      ],
    ),

    // Link message (YouTube Educational)
    const Message(
      id: '8',
      sender: 'Mrs. Smith',
      message: 'Great educational video about photosynthesis',
      time: '3:20 PM',
      date: 'Today',
      type: 'link',
      linkPreview: LinkPreview(
        url: 'https://youtube.com/watch?v=example',
        title: 'Photosynthesis Explained - Biology Basics',
        description:
            'Learn how plants convert sunlight into energy through this detailed explanation.',
        imageUrl:
            'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=300',
        siteName: 'YouTube',
      ),
    ),

    // Mixed message with text and document
    const Message(
      id: '9',
      sender: 'Dr. Johnson',
      message:
          'Lab report template and instructions for next week\'s chemistry experiment. Please review before class.',
      time: '4:10 PM',
      date: 'Today',
      type: 'mixed',
      attachments: [
        MessageAttachment(
          id: 'doc2',
          type: 'document',
          url: 'https://example.com/lab_template.docx',
          fileName: 'Chemistry_Lab_Template.docx',
          fileSize: 1024000, // 1MB
        ),
        MessageAttachment(
          id: 'doc3',
          type: 'document',
          url: 'https://example.com/safety_guidelines.pdf',
          fileName: 'Lab_Safety_Guidelines.pdf',
          fileSize: 2048000, // 2MB
        ),
      ],
    ),

    // Text message
    const Message(
      id: '10',
      sender: 'Admin',
      message:
          'Reminder: Tomorrow is the science fair. Please bring your projects by 8:00 AM.',
      time: '5:05 PM',
      date: 'Today',
      type: 'text',
    ),

    // Audio with text
    const Message(
      id: '11',
      sender: 'Mrs. Smith',
      message: 'Quick pronunciation guide for today\'s Spanish lesson',
      time: '5:45 PM',
      date: 'Today',
      type: 'audio',
      attachments: [
        MessageAttachment(
          id: 'audio2',
          type: 'audio',
          url: 'https://example.com/spanish_pronunciation.mp3',
          duration: '2:30',
          fileSize: 1536000, // 1.5MB
        ),
      ],
    ),

    // Link message (Educational Article)
    const Message(
      id: '12',
      sender: 'Dr. Johnson',
      message:
          'Excellent article about climate change and its effects on ecosystems. Required reading for next week.',
      time: '6:15 PM',
      date: 'Today',
      type: 'link',
      linkPreview: LinkPreview(
        url:
            'https://www.nationalgeographic.com/environment/article/climate-change-effects-ecosystems',
        title: 'Climate Change: Understanding the Global Impact on Ecosystems',
        description:
            'A comprehensive look at how rising temperatures and changing weather patterns are affecting wildlife, forests, and marine life around the world.',
        imageUrl:
            'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=300',
        siteName: 'National Geographic',
      ),
    ),

    // Link message without image (GitHub/Code repository)
    const Message(
      id: '13',
      sender: 'Admin',
      message: 'Programming resources for the computer science club',
      time: '6:30 PM',
      date: 'Today',
      type: 'link',
      linkPreview: LinkPreview(
        url: 'https://github.com/flutter/flutter',
        title: 'Flutter - Build apps for any screen',
        description:
            'Flutter is Google\'s UI toolkit for building beautiful, natively compiled applications for mobile, web, and desktop from a single codebase.',
        siteName: 'GitHub',
      ),
    ),

    // July messages (older)
    const Message(
      id: '14',
      sender: 'Mrs. Smith',
      message: 'Summer break assignments are now available on the portal',
      time: '2:15 PM',
      date: '15 July 2025',
      type: 'text',
    ),

    const Message(
      id: '15',
      sender: 'Dr. Johnson',
      message: 'Chemistry lab schedule for next semester posted',
      time: '11:45 AM',
      date: '15 July 2025',
      type: 'text',
    ),

    // Yesterday's messages
    const Message(
      id: '16',
      sender: 'Mrs. Smith',
      message: 'Don\'t forget to bring your calculators tomorrow!',
      time: '4:30 PM',
      date: '24 August 2025',
      type: 'text',
    ),

    const Message(
      id: '17',
      sender: 'Dr. Johnson',
      message: 'Lab safety briefing completed successfully',
      time: '3:15 PM',
      date: '24 August 2025',
      type: 'text',
    ),

    // Today's messages (earlier)
    const Message(
      id: '18',
      sender: 'Admin',
      message: 'Good morning! Welcome back to school.',
      time: '8:00 AM',
      date: 'Today',
      type: 'text',
    ),
  ];
});
