🧭 MyCommunityApp – Flutter Build Plan (v2)
1. Purpose

MyCommunityApp is a civic infrastructure reporting platform empowering South Africans to report local infrastructure issues — potholes, broken streetlights, sewage leaks, etc. — directly to municipalities.

The goal: enable real-time issue reporting, improve government response efficiency, increase transparency, and empower citizens to improve their communities.

2. Scope of Work

We will build:

Full Flutter mobile app (Android + iOS)

Core UI, Navigation, and Local Logic

Mock integration layer for testing (Supabase integration later)

Production-ready, modular architecture with clean structure and documentation

We will not build:

Backend (Node.js, Supabase)

Web dashboard for municipalities

Real backend integration (until a later milestone)

3. Architecture Overview
Flutter App Layers
lib/
 ┣ core/                # App-wide config, themes, constants
 ┣ features/            # Modular feature folders (auth, reports, map, profile, etc.)
 ┣ shared/              # Common widgets, helpers, services
 ┣ main.dart            # Entry point


Each feature module follows:

features/
 ┗ auth/
    ┣ data/         # Models, mock data
    ┣ presentation/ # UI screens & widgets
    ┣ logic/        # Providers, blocs, or controllers

Core Technologies

State Management: Riverpod

Navigation: GoRouter

Maps: Google Maps Flutter

Theming: Material 3 + MyCommunity brand colors

Storage (later): Supabase / Local JSON mocks

Style Guide

Primary color: #F9844A (orange)

Secondary color: #264653 (teal)

Typography: clean, modern sans-serif

Tone: empowering, straightforward, energised

4. Core Features and User Flows
A. Authentication Flow

Splash Screen → quick logo screen; checks auth state

Login Screen → email/password; forgot password; sign up links

Sign Up Screen → name, email, password; form validation

Forgot Password Screen → email input → confirmation message

Home Screen → entry point after login

B. Report Submission Flow

Home Screen

Prominent “Report an Issue” button

Quick access: “My Submissions” & “Map”

Report Issue Screen

Take photo (camera/gallery)

Select category (dropdown or chips)

Add description

Capture GPS location

Submit (only enabled when valid)

Submission Confirmation Screen

“Thank you” message

CTA: return to home

C. My Submissions Flow

My Submissions Screen

List of user’s reports

Cards: photo, category, status

Report Detail Screen

Full details: photo, category, description, GPS, status

Status: Pending → Verified → Resolved

D. Public Map View Flow

Map Screen

Google Map view with report pins

Tap pin → pop-up card with image, category, status

Filter/Zoom controls (future)

5. Development Phases
Phase 1: Project Setup

Initialize Flutter project

Install core dependencies:

flutter_riverpod

go_router

google_maps_flutter

geolocator

image_picker

http

shared_preferences

Create folder structure

Add routing skeleton (GoRouter)

Add theming + constants

Create placeholder screens (Splash, Login, Home)

Phase 2: Authentication Module

Implement Splash, Login, Signup, Forgot Password

Form validation + error handling

Mock authentication (local service)

Basic navigation flow from auth → home

Phase 3: Reporting Module

Build Home + Report Issue + Confirmation screens

Integrate camera + image picker

Integrate GPS via Geolocator

Form validation + local submission (mock)

Confirmation modal + redirect to home

Phase 4: My Submissions

Display local list of reports

Build detailed view screen

Mock data service to simulate backend

Phase 5: Map Module

Integrate Google Maps Flutter

Add mock report pins

Pop-up cards on tap

Phase 6: Polish & Deploy

Global theming consistency

Reusable shared widgets

Splash/logo + app icon setup

Integration tests for major flows

Prepare for release (Play Store & App Store)

6. Mock Integration Plan

Until backend integration is ready:

Store all data in local JSON or Dart constants

Use service interfaces (e.g., ReportService, AuthService)

Replace mock services later with Supabase implementations

7. Testing Approach

Use high-level “integration-style” tests

Simulate user behavior instead of unit testing internal logic

Key test scenarios:

Login success/failure

Submit a report

View submissions list

Rollback strategy: after 3 failed fix attempts, git reset

8. Version Control Strategy

Branches:

main → stable

feature/auth

feature/report

feature/map

Commit frequently after each working phase

Always maintain one “working build” branch

9. Future Features (Phase 2+)

Push notifications (Firebase)

Gamification (points + leaderboard)

Offline reporting

Multilingual support

Department escalation & SLA tracking

Full Supabase integration

Analytics dashboard

10. LLM Collaboration Guidelines

Store this plan in /docs/plan.md

Build section-by-section, referencing this plan

Use screenshots for design inspiration when needed

Use LLM as a teacher: ask to explain code line by line

Refactor frequently

Maintain modular APIs between features

11. Report Categories & Data Model
A. Road 🛣️
Subcategory	Description
Pothole	Damaged road surface, uneven pavement
Faded Road Markings	Missing crosswalks, unclear lines
Missing or Damaged Signs	Stop/street signs missing
Faulty Streetlights	Non-working or flickering lights
Drainage Issues	Blocked drains, flooding, broken covers
Obstruction on Road	Debris, branches, illegal dumping
B. Water & Sanitation 💧
Subcategory	Description
Water Leak	Burst pipe, leaking hydrant
Sewerage Leak	Raw sewage overflow
Water Supply Outage	No water or low pressure
Damaged Infrastructure	Broken meter, valve, or service box
C. Public Spaces & Facilities 🌲
Subcategory	Description
Playground Damage	Broken or unsafe play equipment
Graffiti & Vandalism	Damage or graffiti
Park Maintenance	Overgrown or unkempt public areas
Public Restroom Damage	Broken taps, toilets, disrepair
D. Electricity 💡
Subcategory	Description
Power Outage	Unplanned power loss
Faulty Electrical Box	Damaged box, exposed wires
Illegal Connections	Unauthorized wiring
E. Waste Management 🗑️
Subcategory	Description
Illegal Dumping	Unauthorized dumping
Uncollected Rubbish	Missed collection, overflowing bins
Damaged Bins	Broken or missing bins
Data Model Example
const reportCategories = [
  {
    "name": "Road",
    "emoji": "🛣️",
    "subcategories": [
      "Pothole",
      "Faded Road Markings",
      "Missing or Damaged Signs",
      "Faulty Streetlights",
      "Drainage Issues",
      "Obstruction on Road",
    ],
  },
  {
    "name": "Water & Sanitation",
    "emoji": "💧",
    "subcategories": [
      "Water Leak",
      "Sewerage Leak",
      "Water Supply Outage",
      "Damaged Infrastructure",
    ],
  },
  // ...and so on
];

