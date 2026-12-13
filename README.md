# 🚌 RouteX – Elder-Friendly Public & Private Transport Information System

> Simple bus information for everyone — designed for elderly passengers at SECE Bus Stop

---

## 📋 Table of Contents

1. [Project Overview](#project-overview)
2. [Problem Statement](#problem-statement)
3. [Objective](#objective)
4. [Target Users](#target-users)
5. [Key Features](#key-features)
6. [Elder Accessibility Features](#elder-accessibility-features)
7. [Tamil Language Support](#tamil-language-support)
8. [Voice Interaction](#voice-interaction)
9. [Architecture](#architecture)
10. [Technology Stack](#technology-stack)
11. [Database Schema](#database-schema)
12. [API Documentation](#api-documentation)
13. [Installation](#installation)
14. [Environment Variables](#environment-variables)
15. [Database Setup & Seeding](#database-setup--seeding)
16. [Running the Application](#running-the-application)
17. [Admin Dashboard](#admin-dashboard)
18. [Screenshots](#screenshots)
19. [Future Enhancements](#future-enhancements)
20. [Limitations](#limitations)
21. [Assumptions](#assumptions)

---

## Project Overview

**RouteX** is a web-based public transport information system specifically designed for elderly passengers who need simple, clear, and accessible bus timetable information. The system is built around the SECE (Sri Eshwar College of Engineering) bus stop timetable and provides voice interaction, Tamil/English bilingual support, and an elder-optimized interface.

> ⚠️ **Important:** This is a timetable information system only. There is NO ticket booking, seat reservation, or payment functionality.

---

## Problem Statement

Many elderly passengers struggle with existing transportation apps because:

1. Text is too small to read
2. Too many buttons create confusion
3. They may not be comfortable typing
4. They may not know bus numbers
5. Physical timetable boards are hard to read
6. Direction of travel is confusing
7. They may prefer speaking in Tamil
8. They need simple, direct information
9. Limited digital literacy
10. Complex navigation overwhelms them

---

## Objective

Convert the traditional SECE bus stop timetable board into an accessible digital assistant that any elderly person can use within 5 seconds of opening the app.

**Primary flow:**
```
Open Website → "Where do you want to go?" → Speak/Select Destination → See Next Bus → Bus Number + Time + Route → Hear the Information
```

---

## Target Users

- **Primary:** Elderly passengers (60+ years) at SECE bus stop
- **Secondary:** Students, faculty, and general public who need quick bus information
- **Admin:** Transport coordinators who manage timetable data

---

## Key Features

| Feature | Description |
|---------|-------------|
| 🎤 Voice Input | Speak destination using Web Speech API |
| 🔊 Voice Output | Hear bus information read aloud |
| 🕐 Next Bus | Auto-calculates upcoming buses based on current time |
| 🔎 Smart Search | Case-insensitive, alias-aware search |
| 🗺️ Route Planner | "What bus should I take?" guided feature |
| ❤️ Favourites | Save frequent destinations (localStorage) |
| 🕒 Recent Searches | Quick access to previous searches |
| 👴 Elder Mode | Large text, simple layout, high contrast |
| 🌐 Tamil/English | Full bilingual UI with instant switching |
| 📱 PWA Ready | Installable on mobile as app |
| 🔐 Admin Panel | Manage buses, timetables, stops, import CSV |
| 📤 CSV Import | Bulk import timetable data |

---

## Elder Accessibility Features

### Visual
- **Text Size:** Normal → Medium → Large → Extra Large (persisted in localStorage)
- **High Contrast Mode:** Improved contrast for visually impaired users
- **Large Buttons:** Minimum 48px touch target (up to 64px in elder mode)
- **Clear Visual Hierarchy:** Important information shown prominently
- **Color + Icon:** Never relies on color alone for meaning

### Interaction
- **Huge Tap Targets:** No tiny buttons or icons
- **Voice Input:** Tap to speak destination
- **Voice Output:** Tap 🔊 Hear on any bus card
- **Simplified Navigation:** Only 3 nav items in elder mode (vs 5)
- **One-tap Destinations:** Popular destinations as large buttons

### Accessibility Standards
- WCAG 2.1 AA compliant contrast ratios
- ARIA labels on all interactive elements
- Keyboard navigable with visible focus indicators
- Semantic HTML structure
- Screen reader compatible
- Skip-to-content link

---

## Tamil Language Support

Full bilingual support with instant switching:

| English | Tamil |
|---------|-------|
| Where do you want to go? | நீங்கள் எங்கு செல்ல விரும்புகிறீர்கள்? |
| Next Bus | அடுத்த பேருந்து |
| Bus Number | பேருந்து எண் |
| Departure Time | புறப்படும் நேரம் |
| Speak your destination | உங்கள் செல்லுமிடத்தை சொல்லுங்கள் |
| Hear | கேளுங்கள் |

### Tamil Destination Aliases
- பொள்ளாச்சி → Pollachi
- கிணத்துக்கடவு → Kinathukadavu
- வடசித்தூர் → Vadasithur
- மெட்டுவாவி → Mettuvavi
- (and more in `server/src/utils/timeUtils.ts`)

---

## Voice Interaction

### Voice Input (Web Speech API)
- Works in Chrome, Edge, and modern browsers
- Supports English (`en-IN`) and Tamil (`ta-IN`)
- Recognizes natural phrases:
  - "I want to go to Pollachi"
  - "Pollachi poganum"
  - "Bus to Kinathukadavu"
  - "Show 4B bus"

### Voice Output (SpeechSynthesis API)
- Every bus card has a 🔊 **Hear** button
- Reads bus number, departure time, and route
- Tamil output when Tamil language is selected
- Example: *"Bus 4B. Departure at 7:40 AM. Route: Pollachi to Mettuvavi via SECE."*

### Fallback
If voice is unsupported: *"Voice input is not supported on this browser. Please type your destination."*

---

## Architecture

```
┌─────────────────────────────────────────────────────┐
│                    CLIENT (React)                    │
│  ┌──────────┐  ┌──────────┐  ┌────────────────────┐ │
│  │  Pages   │  │Components│  │  Context/Hooks     │ │
│  │ HomePage │  │ BusCard  │  │ AccessibilityCtx   │ │
│  │SearchPage│  │VoiceInput│  │ FavouritesCtx      │ │
│  │AdminPage │  │ Header   │  │ useSpeech          │ │
│  │ Settings │  │ BottomNav│  │ useTranslation     │ │
│  └──────────┘  └──────────┘  └────────────────────┘ │
│           │ Vite Proxy /api → localhost:5000         │
└───────────┼─────────────────────────────────────────┘
            │
┌───────────▼─────────────────────────────────────────┐
│                 SERVER (Express)                     │
│  ┌───────────┐  ┌──────────────┐  ┌──────────────┐  │
│  │  Routes   │  │ Controllers  │  │  Middleware  │  │
│  │ /api      │  │ timetable    │  │ JWT Auth     │  │
│  │ /api/admin│  │ bus/stop     │  │ Rate Limit   │  │
│  └───────────┘  │ admin        │  │ CORS/Helmet  │  │
│                 └──────────────┘  └──────────────┘  │
│                        │                            │
│              ┌──────────▼────────┐                  │
│              │  JSON Database    │                  │
│              │  server/src/data/ │                  │
│              │  db.json          │                  │
│              └───────────────────┘                  │
└─────────────────────────────────────────────────────┘
```

---

## Technology Stack

### Frontend
| Technology | Version | Purpose |
|-----------|---------|---------|
| React | 18.x | UI framework |
| TypeScript | 5.x | Type safety |
| Vite | 5.x | Build tool & dev server |
| Tailwind CSS | 3.x | Utility-first styling |
| Lucide React | 0.294 | Icons |
| Web Speech API | Browser-native | Voice input/output |

### Backend
| Technology | Version | Purpose |
|-----------|---------|---------|
| Node.js | 18+ | Runtime |
| Express.js | 4.18 | HTTP server |
| TypeScript | 5.x | Type safety |
| bcryptjs | 2.4 | Password hashing |
| jsonwebtoken | 9.x | Admin JWT auth |
| helmet | 7.x | Security headers |
| cors | 2.8 | Cross-origin requests |
| express-rate-limit | 7.x | Rate limiting |

### Storage
| Storage | Purpose |
|---------|---------|
| JSON file (`db.json`) | Timetable data (local, no setup required) |
| localStorage | Accessibility settings, favourites, recent searches |

---

## Database Schema

### Timetable (core entity)
```typescript
{
  id: string (UUID)
  busId: string
  routeId: string
  busNumber: string           // e.g. "4B", "19/28", "S2"
  source: string              // e.g. "Pollachi"
  via: string                 // always "SECE"
  destination: string         // e.g. "Mettuvavi"
  departureTime: string       // 24hr format "07:40"
  departureTimeDisplay: string // "07:40 AM"
  direction: enum             // TOWARDS_VADASITHUR | TOWARDS_KINATHUKADAVU | OTHER
  directionLabel: string
  transportType: enum         // PUBLIC | PRIVATE
  operatingDays: string[]
  isActive: boolean
}
```

### Bus
```typescript
{
  id: string
  busNumber: string
  routeName: string
  transportType: 'PUBLIC' | 'PRIVATE'
  operatorName?: string
  isActive: boolean
}
```

### Stop
```typescript
{
  id: string
  name: string
  nameTamil?: string
  aliases: string[]
  isActive: boolean
}
```

### Admin User
```typescript
{
  id: string
  username: string
  passwordHash: string  // bcrypt
  role: 'ADMIN' | 'SUPER_ADMIN'
}
```

---

## API Documentation

### Public Endpoints (no auth required)

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/health` | Health check |
| GET | `/api/buses` | List all buses |
| GET | `/api/buses/:busNumber` | Get bus + its timetables |
| GET | `/api/stops` | List all stops |
| GET | `/api/routes` | List all routes |
| GET | `/api/timetables` | All timetable entries |
| GET | `/api/timetables/next` | Next upcoming buses |
| GET | `/api/search?query=Pollachi` | Smart search |
| GET | `/api/search?destination=Mettuvavi` | Search by destination |
| GET | `/api/search?source=Pollachi` | Search by source |
| GET | `/api/search?busNumber=4B` | Search by bus number |
| GET | `/api/plan?from=Pollachi&to=Kinathukadavu` | Route planner |
| GET | `/api/transport/public` | Public buses only |
| GET | `/api/transport/private` | Private buses only |
| GET | `/api/help` | Emergency/help contacts |
| GET | `/api/vehicles/live` | Live tracking (placeholder) |

### Admin Endpoints (JWT required)

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/api/admin/login` | Get JWT token |
| GET | `/api/admin/dashboard` | Stats overview |
| GET | `/api/admin/buses` | List buses |
| POST | `/api/admin/buses` | Create bus |
| PUT | `/api/admin/buses/:id` | Update bus |
| DELETE | `/api/admin/buses/:id` | Delete bus |
| GET | `/api/admin/timetables` | List timetables |
| POST | `/api/admin/timetables` | Add timetable entry |
| PUT | `/api/admin/timetables/:id` | Update entry |
| DELETE | `/api/admin/timetables/:id` | Remove entry |
| GET | `/api/admin/stops` | List stops |
| POST | `/api/admin/stops` | Add stop |
| PUT | `/api/admin/stops/:id` | Update stop |
| DELETE | `/api/admin/stops/:id` | Remove stop |
| POST | `/api/admin/import` | Import CSV data |
| PUT | `/api/admin/help` | Update help contacts |

### Example API Responses

**GET /api/timetables/next**
```json
{
  "success": true,
  "data": [
    {
      "timetable": {
        "busNumber": "4B",
        "source": "Pollachi",
        "via": "SECE",
        "destination": "Mettuvavi",
        "departureTimeDisplay": "07:40 AM",
        "directionLabel": "Towards Vadasithur",
        "transportType": "PUBLIC"
      },
      "minutesFromNow": 15,
      "timeLabel": "15 minutes from now"
    }
  ],
  "meta": { "count": 3, "firstBusTomorrow": null }
}
```

**GET /api/search?query=Pollachi**
```json
{
  "success": true,
  "data": [ /* array of Timetable objects */ ],
  "count": 8
}
```

---

## Installation

### Prerequisites
- Node.js 18 or higher
- npm 8 or higher
- Windows / macOS / Linux

### Step 1: Clone / Navigate to project
```bash
cd routex
```

### Step 2: Install all dependencies
```bash
# Install server dependencies
cd server
npm install

# Install client dependencies
cd ../client
npm install

cd ..
```

---

## Environment Variables

Copy the example env file for the server:

```bash
cp .env.example server/.env
```

**server/.env:**
```env
PORT=5000
NODE_ENV=development
JWT_SECRET=routex_super_secret_jwt_key_change_in_production
ADMIN_USERNAME=admin
ADMIN_PASSWORD=admin123
USE_MONGODB=false
MONGODB_URI=mongodb://localhost:27017/routex
CORS_ORIGIN=http://localhost:5173
```

> ⚠️ **Security Note:** Change `JWT_SECRET` and `ADMIN_PASSWORD` before deploying to production.

---

## Database Setup & Seeding

The app uses a local JSON file as the database (no MongoDB installation required).

### Seed the database:
```bash
cd server
npm run seed
```

This will:
1. Create `server/src/data/db.json`
2. Insert all 45 SECE bus stop timetable entries
3. Insert 6 bus numbers (33D, 4B, 19/28, S2, 46, Balaji)
4. Insert 14 stops with Tamil names and aliases
5. Create the admin user

**Output:**
```
🌱 RouteX Seeding Started...
✅ Seeding complete!
   🚌 Buses: 6
   🛣️  Routes: 45
   🚏 Stops: 14
   🕐 Timetable entries: 45
   👤 Admin users: 1
   📞 Help contacts: 3

🔐 Admin credentials:
   Username: admin
   Password: admin123
```

---

## Running the Application

### Terminal 1 — Start Backend Server
```bash
cd server
npm run dev
```
Server starts at: **http://localhost:5000**

### Terminal 2 — Start Frontend
```bash
cd client
npm run dev
```
Frontend starts at: **http://localhost:5173**

### Verify the setup:
1. Open http://localhost:5173 — Main user interface
2. Open http://localhost:5000/health — Backend health check
3. Open http://localhost:5173/admin — Admin dashboard (or append /admin to URL)

---

## Admin Dashboard

Access the admin panel at: **http://localhost:5173** → Settings → Admin Dashboard

**Default credentials:**
```
Username: admin
Password: admin123
```

### Admin Features:
- 📊 **Dashboard** — Total buses, routes, stops, public/private counts
- 🚌 **Manage Buses** — Add, view, delete bus numbers
- 🕐 **Manage Timetables** — Full CRUD for timetable entries, search/filter
- 🚏 **Manage Stops** — Add stops with Tamil names and search aliases
- 📤 **Import CSV** — Bulk import timetable data

### CSV Import Format:
```csv
busNumber,source,via,destination,departureTime,departureTimeDisplay,direction,transportType
4B,Pollachi,SECE,Mettuvavi,07:40,07:40 AM,TOWARDS_VADASITHUR,PUBLIC
S2,Kinathukadavu,SECE,Senjerimalai,10:05,10:05 AM,TOWARDS_VADASITHUR,PUBLIC
```

---

## Screenshots

> *(To be added after UI screenshots are captured)*

| Screen | Description |
|--------|-------------|
| Home Page | Main screen with voice input and popular destinations |
| Search Results | Bus cards with hear button and details |
| Voice Input | Microphone animation while listening |
| Admin Dashboard | Statistics overview |
| Admin Timetables | Timetable management table |
| Tamil Mode | Full Tamil language UI |
| Elder Mode | Extra-large text and simplified layout |

---

## Future Enhancements

### Phase 2 — GPS & Real-time
- [ ] IoT GPS device integration with bus vehicles
- [ ] Real-time bus location on map (`GET /api/vehicles/live`)
- [ ] Estimated Time of Arrival (ETA) based on GPS
- [ ] Live timetable deviation alerts

### Phase 3 — Intelligence
- [ ] AI-powered route recommendation
- [ ] Crowd-level estimation (via IoT sensors)
- [ ] Accessibility-aware route suggestions
- [ ] Natural language understanding (NLP)

### Phase 4 — Notifications
- [ ] WhatsApp notifications for next bus
- [ ] SMS alerts for elderly users without smartphones
- [ ] Emergency alert broadcasting

### Phase 5 — Multi-operator
- [ ] Transport operator portal for private bus operators
- [ ] College bus schedule integration
- [ ] Company shuttle registration

### Phase 6 — Advanced Accessibility
- [ ] Text-to-speech for entire timetable
- [ ] Visual impairment mode with high-contrast map
- [ ] Offline-first with service workers
- [ ] Voice-only navigation mode

---

## Limitations

1. **No real-time data:** All timings are scheduled timetable only. Actual bus positions are not tracked.
2. **No ticket booking:** This is purely an information system. No payments or reservations.
3. **Browser Speech API:** Voice recognition requires Chrome or Edge (not supported in Safari/Firefox).
4. **Tamil voice output:** Tamil text-to-speech quality depends on the device's installed voices.
5. **Single stop:** Currently configured for SECE bus stop only. Multi-stop expansion requires data.
6. **No user accounts:** Basic users have no login. Preferences stored in localStorage only.
7. **JSON database:** For production, should be migrated to MongoDB or PostgreSQL.
8. **No SMS:** WhatsApp/SMS notifications not implemented in v1.

---

## Assumptions About Timetable Data

1. **All buses pass through SECE** — Every timetable entry uses SECE as the via point.
2. **Operating days** — All buses assumed to operate every day (Mon-Sun) unless data specifies otherwise.
3. **Transport type** — "Balaji" bus is classified as PRIVATE; all others are PUBLIC. No explicit government/private designation in the source timetable.
4. **Direction classification:**
   - "TOWARDS VADASITHUR" direction = `TOWARDS_VADASITHUR`
   - "TOWARDS KINATHUKADAVU" direction = `TOWARDS_KINATHUKADAVU`
5. **Times are local IST** — All departure times assumed to be Indian Standard Time (UTC+5:30).
6. **No live tracking** — The timetable represents scheduled departure times from SECE only.

---

## Project Structure

```
routex/
├── client/                        # React frontend
│   ├── public/
│   │   └── manifest.json          # PWA manifest
│   ├── src/
│   │   ├── components/
│   │   │   ├── AccessibilityPanel.tsx
│   │   │   ├── BottomNav.tsx
│   │   │   ├── BusCard.tsx
│   │   │   ├── Header.tsx
│   │   │   ├── PlanRoute.tsx
│   │   │   └── VoiceInput.tsx
│   │   ├── context/
│   │   │   ├── AccessibilityContext.tsx
│   │   │   └── FavouritesContext.tsx
│   │   ├── hooks/
│   │   │   ├── useSpeech.ts
│   │   │   └── useTranslation.ts
│   │   ├── pages/
│   │   │   ├── AdminPage.tsx
│   │   │   ├── BusesPage.tsx
│   │   │   ├── FavouritesPage.tsx
│   │   │   ├── HomePage.tsx
│   │   │   ├── SearchPage.tsx
│   │   │   └── SettingsPage.tsx
│   │   ├── services/
│   │   │   └── api.ts
│   │   ├── translations/
│   │   │   └── index.ts
│   │   ├── types/
│   │   │   └── index.ts
│   │   ├── App.tsx
│   │   ├── index.css
│   │   └── main.tsx
│   ├── index.html
│   ├── package.json
│   ├── tailwind.config.js
│   └── vite.config.ts
│
├── server/                        # Express backend
│   ├── src/
│   │   ├── controllers/
│   │   │   ├── adminController.ts
│   │   │   ├── busController.ts
│   │   │   └── timetableController.ts
│   │   ├── data/
│   │   │   └── db.json            # JSON database (generated by seed)
│   │   ├── middleware/
│   │   │   ├── auth.ts
│   │   │   └── errorHandler.ts
│   │   ├── models/
│   │   │   └── types.ts
│   │   ├── routes/
│   │   │   ├── admin.ts
│   │   │   └── api.ts
│   │   ├── seed/
│   │   │   ├── seedData.ts
│   │   │   └── seedFactory.ts
│   │   ├── tests/
│   │   │   └── basic.test.ts
│   │   ├── utils/
│   │   │   ├── db.ts
│   │   │   └── timeUtils.ts
│   │   └── server.ts
│   ├── .env
│   ├── package.json
│   └── tsconfig.json
│
├── .env.example
├── package.json
└── README.md
```

---

## License

MIT License — Free for educational and non-commercial use.

---

*Built with ❤️ for elderly passengers at SECE Bus Stop*
*RouteX v1.0.0 — September 2026*
