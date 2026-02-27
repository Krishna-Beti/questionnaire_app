# 📋 Flutter Questionnaire App

A fully functional **Flutter Questionnaire Application** built using **Flutter (latest stable version 3.41.2)** and **GetX** for state management, following a clean **MVC-based layered architecture**.

This project was completed within the given **36-hour timeline**, focusing on clean structure, proper state handling, offline-first storage, and smooth UI flow.

---

## 🚀 Overview

The application allows users to:

- Register using Phone & Password
- Login securely
- View questionnaire categories
- Attempt MCQ-based questionnaires
- Submit responses (with mandatory validation)
- Store submissions offline with Lat/Long
- View submission history in Profile
- Logout securely

All submission data persists even after:
- App restart
- Logout/Login

---

## 🛠 Tech Stack

- **Flutter**
- **GetX** – State Management & Navigation
- **MVC Pattern (Layered Architecture)**
- **Dio + Retrofit** – API Handling
- **SQLite** – Offline Storage
- **Geolocator + Permission Handler** – Location Services
- **MockAPI.io** – Mock Backend APIs
- **Localization (l10n)** support

---

## 🏗 Architecture Approach

The project follows a clean separation of concerns:

- **Models** → Data structures
- **Views** → UI Screens
- **Controllers** → Business logic & state management
- **Data Layer** → API service & local storage abstraction
- **Core Layer** → Routing, DI, utilities, reusable widgets

This structure ensures scalability, maintainability, and clean code practices.

---

## 🔐 Authentication Flow

- Register with phone & password (with validation)
- Unique user validation using SQLite constraints
- Login with stored credentials
- Session saved locally
- Logout clears session and navigates back to login

---

## 🏠 Home Screen

- Displays questionnaire categories (GK, Maths)
- Categories are static (due to MockAPI free tier limit of 2 endpoints)
- Questions are fetched dynamically from Mock API

---

## ❓ Questionnaire Screen

- 5 MCQ-type questions
- Single selection per question
- All questions must be answered before submission
- No scoring logic (as per requirement)

---

## 📤 Submission Logic

On submission:

- Validate all answers
- Request runtime location permission
- Handle denied/permanently denied cases via custom dialog
- Check GPS status
- Fetch real-time Lat/Long
- Store submission locally including:
    - Questionnaire ID & Name
    - Answer JSON
    - Date & Time
    - Latitude & Longitude

After success:
- Show confirmation
- Navigate back to Home

---

## 💾 Offline Storage

All submissions are stored locally using **SQLite**.

Data includes:
- Submission count
- DateTime
- Lat/Long
- Questionnaire details

Data persists after restart and logout/login.

Each user can see **only their own submissions**, ensuring proper user-wise data isolation.

---

## 👤 Profile Screen

Displays:

- Logged-in user mobile number
- Total questionnaires submitted
- Submission history list with:
    - Questionnaire name
    - Submission date
    - Total answers
    - Location (Lat, Long)

---

## 🌟 Key Highlights

✔ Clean MVC-based architecture  
✔ Proper GetX state management  
✔ Reactive UI using Obx  
✔ Dio + Retrofit API abstraction  
✔ SQLite offline-first implementation  
✔ Location permission & GPS handling  
✔ User-wise data separation  
✔ Clean navigation flow  
✔ Responsive layout

---

## 🏆 Conclusion

This Flutter Questionnaire App fulfills all functional and technical requirements specified in the assignment.

The implementation demonstrates:

- Strong Flutter fundamentals
- Structured architecture understanding
- Offline-first design
- Proper state and navigation handling
- Clean and scalable code practices

Completed successfully within the specified 36-hour timeline.