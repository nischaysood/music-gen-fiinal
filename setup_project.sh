#!/usr/bin/env bash
# AI Music Generation SaaS Setup Script

set -e

# Curated, beautiful colors for a premium terminal experience
GREEN="\033[1;32m"
BLUE="\033[1;34m"
CYAN="\033[1;36m"
YELLOW="\033[1;33m"
RESET="\033[0m"

echo -e "${CYAN}======================================================${RESET}"
echo -e "${GREEN}      🎵 AI Music Generation SaaS Project Setup 🎵    ${RESET}"
echo -e "${CYAN}======================================================${RESET}"

# 1. Backend Setup
echo -e "\n${BLUE}[Step 1/3] Setting up Python Backend...${RESET}"
cd backend
if [ -d ".venv" ]; then
    echo -e "${YELLOW}Virtual environment .venv already exists. Skipping creation...${RESET}"
else
    echo -e "Creating Python 3.12 virtual environment..."
    python3 -m venv .venv
fi

echo -e "Activating virtual environment and installing packages..."
source .venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
pip install modal

echo -e "${GREEN}✓ Backend dependencies installed successfully!${RESET}"
cd ..

# 2. Frontend Setup
echo -e "\n${BLUE}[Step 2/3] Setting up Next.js Frontend...${RESET}"
cd frontend
echo -e "Installing Node dependencies (this may take a minute)..."
npm install

echo -e "Generating Prisma Client..."
npx prisma generate

echo -e "${GREEN}✓ Frontend packages and Prisma client set up successfully!${RESET}"
cd ..

# 3. Completion and Instructions
echo -e "\n${CYAN}======================================================${RESET}"
echo -e "${GREEN}        🎉 Setup Completed Successfully! 🎉           ${RESET}"
echo -e "${CYAN}======================================================${RESET}"
echo -e "\n${YELLOW}To run your new project, follow these simple steps:${RESET}"
echo -e "\n${CYAN}1. Start the PostgreSQL database:${RESET}"
echo -e "   Make sure Docker Desktop is open and run:"
echo -e "   ${GREEN}cd frontend && ./start-database.sh${RESET}"
echo -e "   This will start a PostgreSQL container using your .env settings."
echo -e "\n${CYAN}2. Initialize the database schema:${RESET}"
echo -e "   ${GREEN}npx prisma db push${RESET}"
echo -e "\n${CYAN}3. Run the development servers:${RESET}"
echo -e "   In one terminal, start Next.js:"
echo -e "   ${GREEN}npm run dev${RESET}"
echo -e "   In another terminal, start the local Inngest queue dev server:"
echo -e "   ${GREEN}npx inngest-cli@latest dev${RESET}"
echo -e "\n${CYAN}4. Deploy backend to Modal (GPU Serverless):${RESET}"
echo -e "   Activate backend virtual env and authenticate:"
echo -e "   ${GREEN}cd backend && source .venv/bin/activate${RESET}"
echo -e "   ${GREEN}modal setup${RESET}"
echo -e "   Deploy the FastAPI endpoints to Modal:"
echo -e "   ${GREEN}modal deploy main.py${RESET}"
echo -e "\nEnjoy creating some AI Music! 🚀"
