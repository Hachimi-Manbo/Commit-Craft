#!/bin/bash

# Usage: Run and follow the prompts, input 'xxx' to finish the description
# Note: The script will first ask about README update, only run 'git add .' if updated (to avoid accidental operations)

# Ask: Did you update the README? (y/n)
read -p "✨ Did you update the README? (y/n) " readme
if [[ "$readme" != "y" ]]; then
    echo "🚫 Okay, no changes made. Exiting. (Maybe you forgot to update README? 😄)"
    exit 0
fi

# Execute git add . (only after confirming README update!)
git add .
echo "✅ Staged all changes (including README update)."

# ✨ Print Conventional Commit Types
echo -e "\n📚 Conventional Commit Types:"
echo "feat: A new feature for the user."
echo "fix: A bug fix."
echo "docs: Documentation only changes."
echo "style: Changes that do not affect the meaning of the code."
echo "refactor: A code change that neither fixes a bug nor adds a feature."
echo "perf: A code change that improves performance."
echo "test: Adding missing tests or correcting existing tests."
echo "build: Changes that affect the build system or external dependencies."
echo "ci: Changes to our CI configuration files and scripts."
echo "chore: Other changes that don’t modify src or test files."
echo "revert: Reverts a previous commit."

# ✨ Enforce valid type input (only accept specified types)
allowed_types="feat fix docs style refactor perf test build ci chore revert"
commit_type=""
while true; do
    read -p "🎯 Enter commit type (choose from: $allowed_types): " commit_type
    if [[ " $allowed_types " =~ " $commit_type " ]]; then
        break
    else
        echo "❌ Invalid commit type. Please choose from the allowed types above."
    fi
done

# Input short summary 
read -p "📝 Enter a short summary (max 50 chars): " summary

# Start detailed description input (one per line, 'xxx' to finish)
echo -e "\n💬 Enter detailed commit messages (one per line, type 'xxx' to finish):"
details=()
while true; do
    read -p "> " line
    if [[ "$line" == "xxx" ]]; then
        break
    fi
    details+=("$line")
done

# ✨ Generate professional commit message (in specified format)
message="$commit_type: $summary"
message+="\n\n"
for d in "${details[@]}"; do
    message+="- $d\n"
done

# Commit via temp file (avoid special character issues)
temp_file=$(mktemp)
echo -e "$message" > "$temp_file"
git commit -F "$temp_file"
rm "$temp_file"

echo -e "\n🎉 Commit created successfully! Here's what it looks like:\n"
echo -e "$message"
echo -e "\n👉 Now push it with: git push"