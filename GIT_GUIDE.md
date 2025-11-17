# Complete Git & GitHub Terminal Guide

## Prerequisites
- Git installed: `git --version`
- GitHub CLI installed: `gh --version`
- GitHub account created

---

## Step 1: Configure Git User (First Time Only)
```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

Verify configuration:
```bash
git config --global user.name
git config --global user.email
```

---

## Step 2: Authenticate with GitHub CLI
```bash
gh auth login
```
Follow the prompts:
- Choose: GitHub.com
- Choose: HTTPS
- Choose: Authenticate with a personal access token OR web browser
- Paste your token or approve in browser

Check authentication status:
```bash
gh auth status
```

---

## Step 3: Initialize Git Repository (in your project folder)
```bash
cd /path/to/your/project
git init
```

---

## Step 4: Add Files to Staging Area
Add all files:
```bash
git add .
```

Or add specific files:
```bash
git add filename.move
```

Check what's staged:
```bash
git status
```

---

## Step 5: Create First Commit
```bash
git commit -m "Initial commit: Add Move contract"
```

View commit log:
```bash
git log --oneline
```

---

## Step 6: Create GitHub Repository from Terminal
Create a PUBLIC repository:
```bash
gh repo create your-repo-name --public --source=. --remote=origin --push -d "Your description here"
```

Create a PRIVATE repository:
```bash
gh repo create your-repo-name --private --source=. --remote=origin --push -d "Your description here"
```

This command does THREE things:
1. Creates repo on GitHub
2. Adds the remote (`origin`)
3. Pushes your commits

---

## Step 7: Verify Push (Optional)
```bash
git remote -v
git log --oneline
git status
```

---

## Complete Workflow Example (All at Once)

```bash
# Navigate to project
cd ~/Downloads/MOVE_CONTRACT

# Configure git
git config --global user.name "Joseph Ochiagha"
git config --global user.email "ochiaghaifeanyichukwu185@gmail.com"

# Check GitHub auth
gh auth status

# Initialize repository
git init

# Stage all files
git add .

# Create first commit
git commit -m "Initial commit: Deploy basic_coin Move contract"

# Create repo on GitHub and push
gh repo create move-contract --public --source=. --remote=origin --push -d "Move smart contract - basic_coin token"

# Done! Your repo is now on GitHub
```

---

## Common Commands for Future Updates

### Make changes and push:
```bash
# Make your code changes...

# Stage changes
git add .

# Commit with message
git commit -m "Update: Added new feature"

# Push to GitHub
git push origin master
```

### Check status:
```bash
git status
```

### View history:
```bash
git log --oneline
```

### Create a new branch:
```bash
git branch feature-name
git checkout feature-name
# Or in one command:
git switch -c feature-name
```

### Switch branches:
```bash
git checkout branch-name
git switch branch-name
```

### Push a specific branch:
```bash
git push origin branch-name
```

### Pull latest changes:
```bash
git pull origin master
```

---

## Troubleshooting

### If you get "fatal: not a git repository":
```bash
git init
```

### If you get authentication error:
```bash
gh auth logout
gh auth login
```

### If remote already exists:
```bash
git remote remove origin
git remote add origin https://github.com/username/repo.git
```

### If you need to change commit message (last commit only):
```bash
git commit --amend -m "New message"
git push origin master --force
```

### If you accidentally committed sensitive data:
```bash
# Remove file from history (advanced)
git filter-branch --tree-filter 'rm -f sensitive-file.txt' HEAD
```

---

## Your Deployment Summary
✅ Move Contract: Deployed to Aptos Devnet
✅ GitHub Repo: https://github.com/Josetic224/move-contract
✅ All files pushed and backed up
