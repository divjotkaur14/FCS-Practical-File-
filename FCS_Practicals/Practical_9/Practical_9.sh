#!/bin/bash
# Practical 9 - Creating and Managing a GitHub Repository and Synchronising Local and Remote Repositories
# Name: Divjot Kaur | Roll No: 2610990249
# Replace the URL below with the address of your own GitHub repository.
REPO_URL="https://github.com/username/repository.git"

# Local repository and first commit
mkdir myproject
cd myproject
git init
echo "# My Project" > README.md
git add README.md
git commit -m "First commit"

# Connect to the remote and push
git branch -M main
git remote add origin "$REPO_URL"
git remote -v
git push -u origin main
git branch -vv

# Second copy: clone, change and push
cd ..
git clone "$REPO_URL" myproject_copy
cd myproject_copy
echo "Change from the second copy" >> README.md
git add README.md
git commit -m "Update from clone"
git push

# First copy receives the new commit
cd ../myproject
git fetch
git pull
git log --oneline
