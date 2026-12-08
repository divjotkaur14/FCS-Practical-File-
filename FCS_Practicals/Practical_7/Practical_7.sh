#!/bin/bash
# Practical 7 - Version Control and Fundamental Git Operations
# Name: Divjot Kaur | Roll No: 2610990249

# 1. Configuration and repository creation
git config --global user.name "Divjot Kaur"
git config --global user.email "your-email@example.com"
git config --global init.defaultBranch main
git config --list
mkdir gitdemo
cd gitdemo
git init
git status

# 2. Staging and committing
echo "# Git Demo" > README.md
echo "print('hello')" > app.py
git status -s          # ?? = untracked
git add .
git status -s          # A = staged
git commit -m "First commit"
git log --oneline

# 3. Viewing changes and commit history
echo "This line was added later." >> README.md
git diff
git add README.md
git commit -m "Update README"
git log
git show --stat

# 4. Branching and merging
git branch feature
git checkout feature
echo "Feature file" > feature.txt
git add feature.txt
git commit -m "Add feature file"
git checkout main
git merge feature
git log --oneline --graph --all
