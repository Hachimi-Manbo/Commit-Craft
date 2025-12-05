#!/bin/bash
set -euo pipefail

# Print current working directory for clarity
echo "📍 Current working directory: $(pwd)"

# Usage: Run and follow the prompts, input 'xxx' to finish the description
# Note: The script will first ask about README update, only run 'git add .' if updated (to avoid accidental operations)

# Ask whether this script should run git add
read -p "✨ Do you want this script to run git add for you? (y/n) " run_add
if [[ "$run_add" == "y" ]]; then
    while true; do
        read -p "📂 Enter the file or directory to add (relative to $(pwd)): " add_target
        if [[ -z "$add_target" ]]; then
            echo "⚠️  Please enter a non-empty path."
            continue
        fi
        if [[ ! -e "$add_target" ]]; then
            echo "❌ Path '$add_target' does not exist in $(pwd). Please try again."
            continue
        fi
        echo "👉 Will run: git add '$add_target'"
        read -p "✅ Proceed with this path? (y/n) " confirm_add
        if [[ "$confirm_add" == "y" ]]; then
            git add "$add_target"
            echo "✅ Staged: $add_target"
            break
        else
            echo "🔄 Okay, let's choose a different path."
        fi
    done
else
    echo "⏭️  Skipping git add step as requested."
fi

# ✨ Print Conventional Commit Types
echo -e "\n📚 Conventional Commit Types:"
echo "feat: A new feature."
echo "fix: A bug fix."
echo "docs: Documentation only changes."
echo "style: Changes that do not affect the meaning of the code."
echo "refactor: A code change that neither fixes a bug nor adds a feature."
echo "perf: A code change that improves performance."
echo "test: Adding missing tests or correcting existing tests."
echo "build: Changes that affect the build system or external dependencies."
echo "ci: Changes to CI configuration files and scripts."
echo "chore: Other changes that do not modify src or test files."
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