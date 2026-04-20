require('dotenv').config();
const crypto = require('crypto');
const express = require('express');
const path = require('path');
const mongoose = require('mongoose');

const cors = require('cors');

const app = express();
const PORT = process.env.PORT || 5001;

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

console.log('Mongo URI:', process.env.MONGODB_URI);


mongoose
  .connect(process.env.MONGODB_URI)
  .then(() => console.log('Connected to MongoDB Atlas'))
  .catch((error) => {
    console.error('MongoDB connection error:');
    console.error(error);
  });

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

app.get('/', (req, res) => {
  res.send('Quiz App Backend is running');
});

app.get('/api/resources', async (req, res) => {


  try {

    const resources = await Resource.find({}).lean();
    res.json(resources);
  } catch (error) {
    console.error('Failed to fetch resources:', error);
    res.status(500).json({ message: 'Failed to fetch resources' });
  }
});

app.post('/api/auth/signup', async (req, res) => {
  try {
    const { username, email, phone, password } = req.body ?? {};

    if (!username || !password) {
      return res
        .status(400)
        .json({ message: 'Username and password are required' });
    }

    // Case-insensitive search
    const usernameRegex = new RegExp(`^${username.trim().replace(/[-\/\\^$*+?.()|[\]{}]/g, '\\$&')}$`, 'i');

    const existingUser = await User.findOne({ username: usernameRegex }).lean();
    if (existingUser) {
      return res.status(409).json({ message: 'Username already exists' });
    }

    const user = await User.create({
      username,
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
    return res.status(500).json({ message: 'Signup failed' });
  }
});

app.post('/api/auth/login', async (req, res) => {
  try {
    const { username, password } = req.body ?? {};

    if (!username || !password) {
      return res
        .status(400)
        .json({ message: 'Username and password are required' });
    }

    // Case-insensitive search
    const usernameRegex = new RegExp(`^${username.trim().replace(/[-\/\\^$*+?.()|[\]{}]/g, '\\$&')}$`, 'i');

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



app.listen(PORT, () => {

  console.log(`Server is running on port ${PORT}`);
});
