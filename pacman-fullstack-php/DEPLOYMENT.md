# Deployment Guide for Pacman Fullstack PHP

## Setup

Your local repository is initialized with two commits ready to push to GitHub.

### Step 1: Create a GitHub Repository

1. Go to [github.com](https://github.com) and sign in
2. Click the "+" icon in the top right → "New repository"
3. Name it: `pacman-fullstack-php`
4. Add a description: "Pacman game with PHP backend and JavaScript frontend"
5. Choose visibility (Public or Private)
6. Click "Create repository"

### Step 2: Push to GitHub

Copy the commands from GitHub (after creating the repo) or use these:

```bash
cd /Users/j/Desktop/pacman-fullstack/pacman-fullstack-php

# Add the remote (replace YOUR_USERNAME)
git remote add origin https://github.com/YOUR_USERNAME/pacman-fullstack-php.git

# Rename branch to main if needed
git branch -M main

# Push to GitHub
git push -u origin main
```

### Step 3: Deploy Frontend to Vercel

1. Go to [vercel.com](https://vercel.com)
2. Sign in with GitHub (or create account)
3. Click "Add New..." → "Project"
4. Select `pacman-fullstack-php` repository
5. Configure build settings:
   - **Framework**: Other
   - **Build Command**: `cd frontend && npm install && npm run build`
   - **Output Directory**: `frontend/dist`
   - **Root Directory**: `./`

6. **Add Environment Variables** (Optional but recommended):
   - Key: `PARCEL_API_BASE`
   - Value: Your production backend URL (or leave empty for local/fallback mode)
   
7. Click "Deploy"

✅ Your game is now live! Vercel will provide your live URL.

## Continuous Deployment

After this setup:
- Every push to the `main` branch automatically deploys to Vercel
- The deployment status appears in your Vercel dashboard
- Your game is updated globally within seconds

## Backend Setup

The PHP backend runs locally by default. For production:

**Option A: Same Machine as Frontend**
- Users access frontend on Vercel
- Frontend connects to local/private backend (won't work from internet)
- Fallback to local storage for scores

**Option B: Deploy Backend to Hosting**
1. Choose a PHP hosting provider (SiteGround, Bluehost, etc.)
2. Upload the `backend/` folder
3. Set `PARCEL_API_BASE` environment variable in Vercel to your backend URL
4. Scores will sync globally

**Option C: Docker Container**
See `backend/README.md` for Docker deployment instructions

## Testing Deployment

After deploying to Vercel:

1. Visit your Vercel project URL
2. Click "Start Game"
3. Play and submit a score
4. Without a backend API, score is saved to browser local storage
5. To use backend scoring:
   - Deploy backend to production server
   - Update Vercel environment variable `PARCEL_API_BASE`
   - Redeploy

## Git Workflow

```bash
# Make changes locally
cd /Users/j/Desktop/pacman-fullstack/pacman-fullstack-php

# View status
git status

# Stage changes
git add .

# Commit
git commit -m "Your commit message"

# Push to GitHub (auto-deploys to Vercel)
git push origin main
```

## Troubleshooting

**Build fails on Vercel**:
- Check build logs in Vercel dashboard
- Ensure `cd frontend && npm install` succeeds locally
- Verify `npm run build` generates output in `frontend/dist`

**Scores not saving**:
- Backend not deployed or URL incorrect
- Check browser console (F12) for API errors
- Game falls back to local storage automatically

**Deployment stuck**:
- Cancel deployment in Vercel dashboard
- Make a small commit and push again
- Check GitHub Actions for any issues

## File Structure for Deployment

```
pacman-fullstack-php/
├── frontend/              # Deployed to Vercel
│   ├── dist/             # Build output (auto-generated)
│   ├── index.html
│   ├── package.json
│   ├── package-lock.json
│   └── [source files]
├── backend/              # Run locally or deploy separately
│   ├── index.php
│   ├── data/
│   └── README.md
├── vercel.json           # Vercel deployment config
├── .gitignore
├── README.md
└── [other files]
```

## Support

For issues:
- Vercel docs: https://vercel.com/docs
- GitHub docs: https://docs.github.com
- PHP backend troubleshooting: See `backend/README.md`
- Frontend issues: See `frontend/README.md`
