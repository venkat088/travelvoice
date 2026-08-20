# TravelVoice

**Real Travel Experiences. Real Problems.**

TravelVoice is an independent traveler-experience research platform. It collects genuine travel stories to understand what travelers actually experience before, during, and after their journeys.

## Tech Stack

- **Frontend**: React 18 + Vite + TypeScript
- **Styling**: Tailwind CSS
- **Icons & Charts**: Lucide React, Recharts
- **Backend / Database**: Supabase (PostgreSQL + Auth)
- **Hosting**: Vercel ready

## Getting Started

### 1. Install dependencies

```bash
npm install
```

### 2. Configure Supabase (Optional for Demo Mode)

Copy `.env.local.example` to `.env.local` and fill in your Supabase credentials:

```bash
cp .env.local.example .env.local
```

Without Supabase configured, the app runs in **demo mode** with rich sample data.

### 3. Start development server

```bash
npm run dev
```

### 4. Admin Dashboard

Visit `/admin/login` and use demo credentials:
- Email: `admin@travelvoice.in`
- Password: `demo1234`

## Database Setup (Supabase)

Run the SQL migration in `supabase/migrations/001_initial.sql` in your Supabase SQL editor.

## Key Features

1. **Brand & Design**: Deep navy (`#1e3a5f`) & teal (`#0d9488`), clean, mobile-first research focus.
2. **Homepage**: Hero, How it Works (Share/Discover/Understand), Category grid, Recent stories.
3. **Share Experience**: 7-Step streamlined story sharing wizard with auto-save drafts.
4. **Explore Feed**: Full search, filters (destination, problem category, traveler type), sorting.
5. **Destination Breakdown**: Problem frequencies, traveler report counts, stories by location.
6. **Experience Details**: Complete story, difficulty/solution/wishes breakdown, social sharing, "useful" feedback.
7. **Admin Dashboard**: Overview stats, Problem Frequency Bar Chart, Destination table, Traveler type analysis, Candidate interview management, and CSV export.
8. **Privacy Protection**: Anonymous submission support and strict PII isolation (contact info is never shown publicly).
