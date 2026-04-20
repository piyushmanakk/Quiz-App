# 🧠 Quiz App

A modern, full-stack Quiz Application built with **Flutter** and **Node.js**. This app allows users to test their knowledge across various topics with a smooth, interactive experience.

---

## 🚀 Features

- **User Authentication**: Secure Signup and Login (SHA256 Hashing).
- **Interactive Quiz Interface**: Responsive UI for a seamless experience.
- **Backend API**: Robust Node.js/Express server linked to MongoDB Atlas.
- **Cross-Platform**: Works on Android, iOS, and Web.

---

## 🛠️ Technology Stack

- **Frontend**: [Flutter](https://flutter.dev/)
- **Backend**: [Node.js](https://nodejs.org/) & [Express](https://expressjs.com/)
- **Database**: [MongoDB Atlas](https://www.mongodb.com/atlas)
- **State Management**: Provider / Clean Architecture

---

## ⚙️ Setup & Installation

### 1. Backend Setup
Navigate to the `backend` directory and install dependencies:
```bash
cd backend
npm install
```

Create a `.env` file in the `backend` folder:
```env
PORT=5001
MONGODB_URI=your_mongodb_connection_string
```

Start the backend server:
```bash
node server.js
```

### 2. Frontend Setup
From the root directory, fetch Flutter dependencies:
```bash
flutter pub get
```

Run the application:
```bash
# For Chrome
flutter run -d chrome

# For Android/iOS
flutter run
```

---

## 📝 Environment Configuration

The backend connects to MongoDB Atlas. Ensure your IP address is whitelisted in your Atlas Dashboard.

For Flutter Web debugging, the backend is configured to allow CORS from all `localhost` ports.

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

---

## 📄 License

This project is licensed under the ISC License.
