# ⌨️ SpeedType Pro — Complete Production App

## 🚀 Quick Start

### Prerequisites
- Node.js 18+ installed

### 1. Install Backend
```bash
cd backend
npm install
node utils/seed.js     # Seeds database with paragraphs & demo accounts
node server.js         # Start server on port 3001
```

### 2. Build & Serve Frontend
```bash
cd frontend
npm install
npm run build          # Builds to frontend/dist/
```
Frontend is auto-served by backend at http://localhost:3001

---

## 🔑 Demo Credentials

| Role  | Email                  | Password   |
|-------|------------------------|------------|
| Admin | admin@speedtype.pro    | Admin@123  |
| User  | demo@speedtype.pro     | Demo@123   |

---

## 📁 Project Structure

```
speedtype-pro/
├── backend/
│   ├── data/               ← JSON database files (auto-created)
│   ├── middleware/
│   │   └── auth.js         ← JWT authentication
│   ├── models/
│   │   └── database.js     ← JSON file-based DB engine
│   ├── routes/
│   │   ├── auth.js         ← Register, Login, Profile
│   │   ├── paragraphs.js   ← Paragraph CRUD
│   │   ├── tests.js        ← Test submit & history
│   │   ├── leaderboard.js  ← Global/Weekly/Monthly/Daily boards
│   │   ├── achievements.js ← Achievement tracking
│   │   └── admin.js        ← Admin panel APIs
│   ├── utils/
│   │   └── seed.js         ← Database seeder
│   └── server.js           ← Express server
│
└── frontend/
    └── src/
        ├── components/
        │   ├── Navbar.jsx
        │   ├── Footer.jsx
        │   └── ProtectedRoute.jsx
        ├── context/
        │   └── AuthContext.jsx
        ├── pages/
        │   ├── Home.jsx
        │   ├── Login.jsx
        │   ├── Register.jsx
        │   ├── TypingTest.jsx  ← Main typing engine
        │   ├── Stats.jsx
        │   ├── Leaderboard.jsx
        │   ├── Achievements.jsx
        │   ├── Profile.jsx
        │   ├── Admin.jsx
        │   └── NotFound.jsx
        └── utils/
            └── api.js          ← All API calls
```

---

## ✅ Features Completed

### Typing Test
- ⚡ Real-time WPM, CPM, Accuracy, Error tracking
- ⏱️ Timer modes: 15s, 30s, 60s, 120s, Custom
- 🎨 Character highlighting (correct=green, wrong=red, current=cursor)
- 📊 Live progress bar
- 🔊 Sound effects (correct/incorrect key sounds)
- 🔄 Paragraph completes test early
- 7 categories of paragraphs (Tech/Edu/Gaming/Biz/Motivation/General/Stories)

### User System
- 🔐 JWT authentication (30-day tokens)
- 📝 Register / Login / Logout
- 👤 Profile editing (username, password)
- 🏆 Level system (1–10 based on best WPM)
- 🔥 Daily streak tracking

### Statistics
- Best WPM & Accuracy
- Total Tests, Words, Practice Time
- Weekly & Monthly breakdowns
- WPM & Accuracy trend charts (Recharts)
- Complete test history table

### Leaderboard
- Global / Daily / Weekly / Monthly boards
- User rank highlight
- Avatar, Level badge, WPM display
- Pagination

### Achievements (13 total)
- Speed milestones: 30, 50, 75, 100 WPM
- Test milestones: 1, 10, 50, 100 tests
- Accuracy badges: 95%, 99%
- Streak badges: 3, 7, 30 days
- Auto-unlocked & shown in results modal

### Admin Panel
- Dashboard with platform stats
- User management: search, ban/unban, delete
- Paragraph management: add, edit, delete, filter
- Category & difficulty filter

### UI/UX
- 🌙 Dark / ☀️ Light mode toggle
- 📱 Fully responsive (mobile, tablet, desktop)
- ✨ Smooth animations & transitions
- 🎯 Premium gradient design
- Toast notifications
- Loading states & skeleton screens

---

## 🌐 Deployment

### Render / Railway / Fly.io
1. Set `PORT` environment variable
2. Run `npm install && node utils/seed.js && node server.js` in backend/
3. Frontend is served from `frontend/dist/` by the backend

### Environment Variables (optional)
```
PORT=3001
JWT_SECRET=your-super-secret-key
```

---

## 🔒 Security
- Passwords hashed with bcrypt (10 rounds)
- JWT tokens (30-day expiry)
- Helmet.js security headers
- CORS configured
- Rate limiting (500 req/15min)
- Admin routes protected
- Ban system for users
