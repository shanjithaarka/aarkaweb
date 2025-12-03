# AARKA Web Application

A modern, responsive Flutter web application for AARKA showcasing projects, services, and company information.

## 🌟 Overview

AARKA Web is a professional corporate website built with Flutter for web, featuring a clean, modern design with dark/light theme support. The application provides information about the company, its packages/services, and includes a contact form for client inquiries.

## ✨ Features

- **Responsive Design** - Fully responsive layout that works on desktop, tablet, and mobile devices
- **Dark/Light Theme** - Toggle between dark and light themes for optimal viewing experience
- **Multi-page Navigation** - Clean navigation between Home, About, Packages, and Contact pages
- **Interactive UI** - Smooth animations and transitions for enhanced user experience
- **Contact Form** - Integrated contact form with Firebase backend for client inquiries
- **Firebase Hosting** - Deployed and hosted on Firebase for reliable performance
- **State Management** - BLoC pattern for predictable state management
- **Dependency Injection** - Get_it and Injectable for clean architecture
- **Routing** - Go Router for declarative routing

## 🚀 Quick Start

### Prerequisites

- Flutter SDK (3.7.2 or higher)
- Dart SDK (3.7.2 or higher)
- Firebase account (for deployment)
- Web browser (Chrome recommended for development)

### Installation

```bash
# Clone the repository
git clone https://github.com/rajajanarthanan/aarkaweb.git
cd aarkaweb

# Install dependencies
flutter pub get

# Run code generation
flutter pub run build_runner build --delete-conflicting-outputs

# Run the application
flutter run -d chrome
```

## 📱 Application Structure

### Pages

- **Home** (`/`) - Landing page with company overview
- **About** (`/about`) - Company information and details
- **Packages** (`/packages`) - Services and packages offered
- **Contact** (`/contact`) - Contact form and company contact information

## 🛠 Technology Stack

- **Framework**: Flutter 3.7.2
- **State Management**: flutter_bloc 9.1.1
- **Dependency Injection**: get_it 8.3.0, injectable 2.5.1
- **Routing**: go_router 17.0.0
- **Networking**: dio 5.9.0
- **Theme**: flex_color_scheme 8.3.1
- **Backend**: Firebase Cloud Functions
- **Hosting**: Firebase Hosting

## 📚 Documentation

For detailed documentation, please refer to:

- [Setup Guide](./SETUP.md) - Detailed installation and configuration
- [Architecture](./ARCHITECTURE.md) - Project architecture and structure
- [Deployment](./DEPLOYMENT.md) - Deployment procedures
- [API Documentation](./API_DOCUMENTATION.md) - API endpoints and services
- [Maintenance](./MAINTENANCE.md) - Maintenance and troubleshooting

## 🔧 Build & Deploy

### Build for Production

```bash
# Build web version
flutter build web --release

# Deploy to Firebase
firebase deploy --only hosting
```

## 📄 License

Copyright © 2024 AARKA. All rights reserved.

## 👥 Contact

For questions or support, please contact through the website contact form or reach out to the development team.

---

**Version**: 1.0.0+1  
**Last Updated**: December 2025
