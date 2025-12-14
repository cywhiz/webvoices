#!/bin/bash

# Define the name for your GitHub and Vercel project based on the current folder name
PROJECT_NAME=$(basename "$(pwd)")
COMMIT_MESSAGE="Initial commit"
GITHUB_USERNAME="cywhiz" 

echo "Project name detected from folder: $PROJECT_NAME"

# --- Part 1: Automate Git setup and push to GitHub ---

echo "Initializing Git, committing, and creating GitHub repository..."

git init &> /dev/null
git add .
git commit -m "$COMMIT_MESSAGE" || echo "No new changes to commit."

gh repo create "$PROJECT_NAME" --public --source=. --push

if [ $? -eq 0 ]; then
    echo "Successfully created GitHub repo and pushed code."
else
    echo "GitHub automation failed. Check the error above."
    exit 1
fi

# --- Part 2: Automate deployment to Vercel ---

echo "Deploying to Vercel and linking project..."

# Link the Vercel project to the new GitHub repository
vercel link --repo="$GITHUB_USERNAME/$PROJECT_NAME"

# Deploy the current directory to Vercel
vercel --prod --confirm --project="$PROJECT_NAME"

echo "Deployment complete. Your project should be available at https://$PROJECT_NAME.vercel.app"
