require('dotenv').config();
const crypto = require('crypto');
const express = require('express');
const path = require('path');
const mongoose = require('mongoose');

const cors = require('cors');

const app = express();
const PORT = process.env.PORT || 5001;
const MONGODB_URI = process.env.MONGODB_URI;

const allowedOrigins = [
  'http://localhost:3000',
  'http://localhost:5001',
  'http://127.0.0.1:5001',
  process.env.FRONTEND_URL,
].filter(Boolean);

app.use(cors({
  origin: (origin, callback) => {
    if (!origin || allowedOrigins.includes(origin) || origin.startsWith('http://localhost:')) {
      callback(null, true);
    } else {
      callback(new Error('Not allowed by CORS'));
    }
  },
  credentials: true,
}));

app.use(express.json());
app.use(express.static(path.join(__dirname, 'public')));

if (!MONGODB_URI) {
  console.error('Missing MONGODB_URI environment variable.');
  process.exit(1);
}

const resourceSchema = new mongoose.Schema(
  {},
  {
    strict: false,
    collection: 'resources',
  },
);

const userSchema = new mongoose.Schema(
  {
    username: { type: String, required: true, unique: true, trim: true },
    email: { type: String, default: '' },
    phone: { type: String, default: '' },
    password: { type: String, required: true },
  },
  {
    collection: 'users',
  },
);

const Resource = mongoose.model('Resource', resourceSchema);
const User = mongoose.model('User', userSchema);

function hashPassword(password) {
  return crypto.createHash('sha256').update(password).digest('hex');
}

function requireMongoConnection(req, res, next) {
  if (mongoose.connection.readyState === 1) {
    return next();
  }
  return res.status(503).json({
    message: 'Database not connected. Please try again shortly.',
  });
}

app.get('/', (req, res) => {
  res.send('Quiz App Backend is running');
});

app.get('/api/resources', requireMongoConnection, async (req, res) => {


  try {

    const resources = await Resource.find({}).lean();
    res.json(resources);
  } catch (error) {
    console.error('Failed to fetch resources:', error);
    res.status(500).json({ message: 'Failed to fetch resources' });
  }
});

app.post('/api/auth/signup', requireMongoConnection, async (req, res) => {
  try {
    const { username, email, phone, password } = req.body ?? {};
    const normalizedUsername = username?.trim();

    if (!normalizedUsername || !password) {
      return res
        .status(400)
        .json({ message: 'Username and password are required' });
    }

    // Case-insensitive search
    const usernameRegex = new RegExp(
      `^${normalizedUsername.replace(/[-\/\\^$*+?.()|[\]{}]/g, '\\$&')}$`,
      'i',
    );

    const existingUser = await User.findOne({ username: usernameRegex }).lean();
    if (existingUser) {
      return res.status(409).json({ message: 'Username already exists' });
    }

    const user = await User.create({
      username: normalizedUsername,
      email: email ?? '',
      phone: phone ?? '',
      password: hashPassword(password),
    });

    return res.status(201).json({
      username: user.username,
      email: user.email,
      phone: user.phone,
    });
  } catch (error) {
    console.error('Signup failed:', error);
    if (error?.code === 11000) {
      return res.status(409).json({ message: 'Username already exists' });
    }
    if (error?.name === 'ValidationError') {
      return res.status(400).json({ message: 'Invalid signup data' });
    }
    return res.status(500).json({ message: 'Signup failed' });
  }
});

app.post('/api/auth/login', requireMongoConnection, async (req, res) => {
  try {
    const { username, password } = req.body ?? {};
    const normalizedUsername = username?.trim();

    if (!normalizedUsername || !password) {
      return res
        .status(400)
        .json({ message: 'Username and password are required' });
    }

    // Case-insensitive search
    const usernameRegex = new RegExp(
      `^${normalizedUsername.replace(/[-\/\\^$*+?.()|[\]{}]/g, '\\$&')}$`,
      'i',
    );

    const user = await User.findOne({
      username: usernameRegex,
      password: hashPassword(password),
    }).lean();

    if (!user) {
      return res.status(401).json({ message: 'Invalid username or password' });
    }

    return res.json({
      username: user.username,
      email: user.email ?? '',
      phone: user.phone ?? '',
    });
  } catch (error) {
    console.error('Login failed:', error);
    return res.status(500).json({ message: 'Login failed' });
  }
});

// Catch-all: serve frontend for any other routes
app.use((req, res) => {
  res.sendFile(path.join(__dirname, 'public', 'index.html'));
});


async function startServer() {
  try {
    await mongoose.connect(MONGODB_URI);
    console.log('Connected to MongoDB Atlas');
    app.listen(PORT, () => {
      console.log(`Server is running on port ${PORT}`);
    });
  } catch (error) {
    console.error('MongoDB connection error:');
    console.error(error);
    process.exit(1);
  }
}

startServer();
