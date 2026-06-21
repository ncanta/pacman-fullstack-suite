# Pacman Fullstack - PHP Version

Live app: https://pacman-fullstack-php-six.vercel.app

GitHub repo: https://github.com/ncanta/pacman-fullstack-suite/tree/main/pacman-fullstack-php/backend

A fullstack Pacman game with a PHP backend API and JavaScript frontend deployed on Vercel.

## Features

- **PHP Backend API**: RESTful API for score management
- **JavaScript Frontend**: Pacman game with ghosts and collectibles
- **Leaderboard**: Top 10 scores stored on the backend
- **Vercel Deployment**: Frontend deployed globally on Vercel
- **Browser Fallback**: Local storage fallback if backend is unavailable

## Project Structure

```
├── backend/
│   ├── index.php          # PHP API endpoints
│   ├── data/              # Persistent data storage (created on first run)
│   └── README.md          # Backend setup guide
├── frontend/
│   ├── index.html         # Main game page
│   ├── index.js           # Game logic
│   ├── GameBoard.js       # Game board management
│   ├── Pacman.js          # Pacman class
│   ├── Ghost.js           # Ghost AI class
│   ├── ghostmoves.js      # Ghost movement algorithms
│   ├── setup.js           # Game constants and levels
│   ├── style.css          # Game styles
│   ├── package.json       # Frontend dependencies
│   ├── sounds/            # Audio files
│   ├── background.jpg     # Game background
│   └── README.md          # Frontend setup guide
├── vercel.json            # Vercel deployment config
├── .gitignore             # Git ignore rules
└── run-local.sh           # Local development script
```

## API Endpoints

### Health Check
```
GET /api/health
```
Returns: `{ "status": "ok" }`

### Get Scores
```
GET /api/scores
```
Returns: Array of score objects with `name`, `score`, and `timestamp`

### Submit Score
```
POST /api/scores
Content-Type: application/json

{
  "name": "PLAYER",
  "score": 1000
}
```
Returns: `{ "saved": true }` (HTTP 201)

## Setup & Running Locally

### Prerequisites
- PHP 7.4+ (with built-in web server)
- Node.js 14+ (for Parcel bundler)
- npm or yarn

### Option 1: Using the run script (Recommended)
```bash
chmod +x run-local.sh
./run-local.sh
```

### Option 2: Manual setup

**Terminal 1 - Backend:**
```bash
cd backend
php -S localhost:8000
```

**Terminal 2 - Frontend:**
```bash
cd frontend
npm install
npm start
```

The game will be available at `http://localhost:1234`

## Deployment

### Frontend on Vercel

1. **Connect GitHub to Vercel**:
   - Push this repository to GitHub
   - Go to [vercel.com](https://vercel.com) and sign in with GitHub
   - Click "Add New..." → "Project"
   - Select this repository
   - Click "Import"

2. **Configure Build Settings**:
   - Framework: "Other"
   - Build Command: `cd frontend && npm install && npm run build`
   - Output Directory: `frontend/dist`
   - Root Directory: `./`

3. **Set Environment Variables** (optional):
   - `PARCEL_API_BASE`: Set to your backend API URL (if using a remote backend)
   - Default (localhost) is already configured in the code

4. **Deploy**:
   - Click "Deploy"
   - Your game will be live at your Vercel domain
   - All future commits to main branch will auto-deploy

### Backend

The PHP backend runs locally during development. For production use, you can:
- Run it on any server with PHP support (Apache, Nginx with PHP-FPM, etc.)
- Use managed PHP hosting services (SiteGround, Bluehost, etc.)
- Deploy as a containerized service with Docker
- Use a VPS or dedicated server

## Configuration

Create a `.env` file in the `frontend` directory to configure the API base URL:

```
PARCEL_API_BASE=http://localhost:8000/backend
```

## How to Play

- **Arrow Keys**: Move Pacman
- **Collect dots**: +10 points
- **Collect power pills** (large dots): +50 points and temporarily scare ghosts
- **Eat scared ghosts**: +100 points each
- **Goal**: Collect all dots to win
- **Game Over**: Touched by a normal ghost

## Technical Details

### Backend (PHP)
- Stateless REST API
- CSV-based data storage (no database required)
- CORS enabled for development
- File locking for concurrent access safety
- Automatic data directory creation

### Frontend (JavaScript)
- ES6 modules
- Parcel bundler for development/production
- Web Audio API for sound effects
- Local storage fallback
- Responsive game board

## Known Limitations

- Scores stored in CSV files (suitable for single-server deployments)
- No user authentication
- No persistent game state
- Ghost AI uses random movement

## Future Enhancements

- Database backend (SQLite, MySQL, PostgreSQL)
- User authentication and profiles
- Multiple difficulty levels
- Enhanced ghost AI (pathfinding, player tracking)
- Mobile support with touch controls
- Multiplayer mode
- Production PHP backend deployment guide

## License

ISC
