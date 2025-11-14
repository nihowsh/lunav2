#!/bin/bash
set -e

echo "Installing system dependencies..."

# Install Python and pip if not available
if ! command -v python3 &> /dev/null; then
    apt-get update
    apt-get install -y python3 python3-pip
fi

# Install ffmpeg if not available
if ! command -v ffmpeg &> /dev/null; then
    apt-get update
    apt-get install -y ffmpeg
fi

# Install yt-dlp
echo "Installing yt-dlp..."
pip3 install -U yt-dlp || python3 -m pip install -U yt-dlp

# Install Node dependencies
echo "Installing Node dependencies..."
npm install

echo "Installation complete!"
