# VideoAI - AI Video Generator Flutter App

A modern, clean, mobile-first AI Video Generator Flutter application that allows users to create videos by entering text or scripts, selecting AI voiceovers, choosing moods and templates, and generating short-form videos.

## Features

✨ **Onboarding Flow** - Beautiful animated onboarding screens
🎨 **Template Selection** - Choose from Instagram Reels, YouTube Shorts, Product Ads, and Storytelling templates
📝 **Script Input** - Write scripts with AI generation assistance
🎙️ **Voice Selection** - Select from multiple AI voices with preview functionality
⚡ **Video Generation** - Real-time progress tracking with animated steps
🎬 **Video Preview** - Preview and export videos in multiple formats
📊 **Dashboard** - View all projects with stats and analytics
💳 **Subscription Management** - Compare plans and upgrade to Pro
⚙️ **Settings** - Comprehensive app settings and preferences

## Project Structure

```
lib/
├── main.dart                           # App entry point
└── screens/
    ├── onboarding_screen.dart          # Onboarding flow
    ├── dashboard_screen.dart           # Home dashboard
    ├── create_video_screen.dart        # Video creation flow
    ├── video_generation_screen.dart    # Generation progress
    ├── video_preview_screen.dart       # Video preview & export
    ├── settings_screen.dart            # App settings
    └── subscription_screen.dart        # Subscription management
```

## Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- iOS Simulator / Android Emulator / Physical Device

### Installation

1. Navigate to the flutter directory:
```bash
cd flutter
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## Design Philosophy

- **Mobile-First**: Optimized for portrait mode and mobile devices
- **Material Design 3**: Modern UI with Material 3 components
- **Smooth Animations**: TweenAnimationBuilder and AnimationController for fluid transitions
- **Gradient Accents**: Purple-to-blue gradients throughout for brand consistency
- **Clean Architecture**: Organized screen-based structure for maintainability

## Key Screens

### Onboarding
- 4 animated steps introducing key features
- Smooth page transitions
- Skip functionality

### Dashboard
- Welcome banner with user stats
- Quick action cards (Videos, Views, Credits, Processing)
- Project grid with thumbnails
- Processing state indicators

### Create Video Flow
1. **Template Selection**: Choose format and mood
2. **Script Input**: Write or AI-generate script
3. **Voice Selection**: Pick AI voice with preview

### Video Generation
- Real-time progress bar
- Step-by-step status updates
- Animated loading states
- Fun facts during generation

### Video Preview
- Video player with play controls
- Export options (MP4 formats)
- Quick share to social platforms
- Edit and delete actions

### Settings
- Account management
- Preferences (notifications, auto-save, quality)
- Storage management
- Support and help

### Subscription
- Current plan overview
- Pro plan features
- Monthly vs Yearly pricing
- Plan comparison table

## Customization

### Colors
Main theme colors are defined in `main.dart`:
- Primary: `#9333EA` (Purple-600)
- Secondary: `#3B82F6` (Blue-600)

### Gradients
Common gradients used throughout:
- Purple-to-Blue: `[#9333EA, #3B82F6]`
- Success: `[#10B981, #059669]`
- Warning: `[#F97316, #EF4444]`

## Building for Production

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## Notes

- All images are loaded from Unsplash URLs as placeholders
- Video generation is simulated with progress animations
- Voice previews are simulated with timed playback
- Subscription flow shows dialogs (integrate with payment gateway for production)

## Future Enhancements

- [ ] Integrate real video generation API
- [ ] Add actual voice synthesis
- [ ] Implement cloud storage
- [ ] Add social media sharing
- [ ] Real payment gateway integration
- [ ] User authentication
- [ ] Team collaboration features
- [ ] Advanced video editing tools

## License

This is a demonstration project for educational purposes.
