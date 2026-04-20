# 🛒 Blinkit Mobile App

A fast and responsive grocery delivery mobile application inspired by Blinkit.  
Built using modern technologies with focus on performance, scalability, and clean UI.

---

## 🚀 Features

- 🔐 User Authentication (Login / Signup)
- 🛍️ Product Browsing & Search
- 🧺 Cart Management
- 💳 Secure Checkout
- 📦 Order Tracking
- ❤️ Wishlist / Favorites
- 🔔 Push Notifications
- 📱 Responsive UI for Android / iOS

---

## 🛠️ Tech Stack

### Frontend
- Flutter 

### Backend
- Node.js + Express

### Database
- Supabase

### Other Tools
- REST APIs
- Redux State Management

---

## 📂 Project Structure

```text
project-root/
│
├── .github/                 # CI/CD workflows, issue templates
├── assets/                  # Fonts, static images, global styles
├── backend/                 # Backend source code (if monorepo)
├── docs/                    # Architecture diagrams, API specs, onboarding
│
├── src/
│   ├── api/                 # Global Axios/Fetch instances, interceptors, base URLs
│   ├── assets/              # Localized assets for the frontend
│   ├── components/          # Shared atomic UI components (Buttons, Inputs, Loaders)
│   ├── constants/           # Global constants (Enums, Theme, App Strings)
│   ├── features/            # THE CORE: Modular feature-based folders
│   │   ├── auth/            # Everything related to Authentication
│   │   │   ├── components/  # Auth-specific UI (LoginForm, SocialButtons)
│   │   │   ├── screens/     # LoginScreen, RegisterScreen
│   │   │   ├── services/    # authService.ts (API calls)
│   │   │   ├── store/       # authSlice.ts (Redux)
│   │   │   └── utils/       # Validation logic for auth
│   │   ├── cart/            # Everything related to Cart functionality
│   │   └── products/        # Everything related to Product catalog
│   ├── hooks/               # Custom global React hooks (useAuth, useLocalStorage)
│   ├── navigation/          # Navigation config, Deep linking, Routes
│   ├── store/               # Redux root configuration (rootReducer, middleware)
│   ├── types/               # Global TypeScript interfaces/types
│   └── utils/               # Global helper functions (formatDate, currencyConverter)
│
├── tests/                   # Integration and E2E tests (Jest, Cypress, Detox)
├── .env.example             # Template for environment variables
├── .eslintrc.json           # Strict linting rules
├── .prettierrc              # Code formatting rules
└── README.md                # High-quality documentation

```

---

## ⚙️ Installation & Setup

```bash
### 1️⃣ Clone the repository
git clone https://github.com/izarvek/blinkit-mobile-app.git
cd blinkit-app 
```

### 2️⃣ Install dependencies
```bash
flutter pub get 
```

### 3️⃣ Setup environment variables
```bash
API_URL=your_api_url
DB_URL=your_database_url 
```

### 4️⃣ Run the project
```bash
flutter run 
```