# Discord Bot

A powerful Discord bot with selfbot capabilities, moderation tools, and video downloading features.

## Features

- **Video Downloader**: Download videos from YouTube, Instagram, TikTok, RedGifs and more
  - Automatic compression to under 10MB
  - Batch download multiple videos
- **Moderation Tools**: Ban, kick, mute, warn, and more
- **Server Management**: Role management, channel locking, slowmode
- **Selfbot Commands**: Personal automation commands

## Local Setup

1. Install Node.js (v16 or higher)

2. Install dependencies:
```bash
npm install
```

3. Create a `config.json` file in the root directory:
```json
{
  "token": "YOUR_BOT_TOKEN_HERE",
  "selfbotToken": "YOUR_SELFBOT_TOKEN_HERE"
}
```

4. Run the bot:
```bash
node bot.js
```

## Deploy to Render

1. **Fork this repository to your GitHub**

2. **Go to [Render.com](https://render.com) and sign in**

3. **Create a New Web Service:**
   - Click "New +" → "Web Service"
   - Connect your GitHub account
   - Select this repository

4. **Configure the service:**
   - **Name:** luna-bot (or any name)
   - **Environment:** Node
   - **Build Command:** `bash install.sh`
   - **Start Command:** `node bot.js`

5. **Add Environment Variables:**
   - Click "Environment" tab
   - Add these variables:
     - `BOT_TOKEN` = your Discord bot token
     - `SELFBOT_TOKEN` = your selfbot token (optional)

6. **Deploy!**
   - Click "Create Web Service"
   - Wait for deployment (takes 5-10 minutes first time)

The bot will automatically install yt-dlp and ffmpeg during deployment!

## Required Files on GitHub

Make sure your GitHub repo has this structure:
```
your-repo/
├── bot.js
├── index.js
├── database.js
├── package.json
├── render.yaml
├── install.sh
├── Aptfile
├── botCommands/
│   └── (all command files)
└── Commands/
    └── (all selfbot command files)
```

## Configuration

- For local: Create `config.json` with your tokens
- For Render: Add tokens as environment variables

## Notes

- The database file (`database.sqlite`) will be created automatically on first run
- Keep your tokens secret and never commit `config.json` to GitHub
- Video downloads require yt-dlp and ffmpeg (auto-installed on Render)
