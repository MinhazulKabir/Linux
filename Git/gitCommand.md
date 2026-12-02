# Git & GitHub Command Reference

A modern, practical Git command cheat sheet for everyday development.

> **Bangla Guide:** Looking for step-by-step explanations in Bengali? See [`GIT.pdf`](./GIT.pdf) or [`GIT.doc`](./GIT.doc) in this folder.

---

## 1. First-Time Setup & Configuration

| Command | Description |
| ------- | ----------- |
| `git config --global user.name "Your Name"` | Set your global commit author name |
| `git config --global user.email "you@example.com"` | Set your global commit author email |
| `git config --global init.defaultBranch main` | Use `main` as the default branch for new repos |
| `git config --list` | View all active Git configuration values |
| `ssh-keygen -t ed25519 -C "you@example.com"` | Generate a modern Ed25519 SSH key for GitHub |

---

## 2. Getting & Creating Projects

| Command | Description |
| ------- | ----------- |
| `git init` | Initialize a new local Git repository |
| `git clone https://github.com/<user>/<repo>.git` | Clone a repository over HTTPS |
| `git clone git@github.com:<user>/<repo>.git` | Clone a repository over SSH |
| `git clone --depth 1 <repo-url>` | Shallow clone (latest commit only, much faster for large repos) |

---

## 3. Basic Snapshotting (Stage, Commit, Remove)

| Command | Description |
| ------- | ----------- |
| `git status` | Check working tree and staging status (`git status -s` for short view) |
| `git add <file>` | Stage a specific file for commit |
| `git add -p` | Interactively stage specific chunks (hunks) of changes |
| `git add -A` | Stage all new, modified, and deleted files |
| `git commit -m "<message>"` | Commit staged changes with a message |
| `git commit -am "<message>"` | Stage all already-tracked modified files and commit |
| `git commit --amend -m "<message>"` | Update the most recent commit message (or add staged changes) |
| `git rm <file>` | Remove a tracked file from disk and stage the deletion |
| `git rm -r <dir>` | Recursively remove a tracked directory |
| `git mv <old> <new>` | Rename or move a tracked file |

---

## 4. Branching, Switching & Merging

> Modern Git (`2.23+`) provides `git switch` for branches and `git restore` for files instead of overloading `git checkout`.

| Command | Description |
| ------- | ----------- |
| `git branch` | List local branches (`*` marks the current branch) |
| `git branch -a` | List all branches (local and remote) |
| `git branch <branch>` | Create a new branch without switching |
| `git switch <branch>` | Switch to an existing branch *(legacy: `git checkout <branch>`)* |
| `git switch -c <new-branch>` | Create a new branch and switch to it *(legacy: `git checkout -b <new-branch>`)* |
| `git switch -c <branch> origin/<branch>` | Create a local tracking branch from a remote branch |
| `git switch -` | Switch back to the previously checked-out branch |
| `git branch -d <branch>` | Delete a merged local branch (`-D` to force delete) |
| `git merge <source-branch>` | Merge `<source-branch>` into the **currently checked-out** branch |
| `git switch main && git merge <feature>` | Switch to `main` and merge `<feature>` into it |
| `git rebase <branch>` | Reapply current branch commits on top of `<branch>` |

---

## 5. Undoing Changes & Stashing

| Command | Description |
| ------- | ----------- |
| `git restore <file>` | Discard unstaged changes in working tree *(legacy: `git checkout -- <file>`)* |
| `git restore --staged <file>` | Unstage a file without losing edits |
| `git revert <commit>` | Create a new commit that safely undoes a past commit |
| `git reset --soft HEAD~1` | Undo last commit while keeping changes staged |
| `git reset --hard HEAD~1` | Permanently discard last commit and working tree changes (use with care) |
| `git stash push -m "<note>"` | Temporarily save dirty working tree changes with a label |
| `git stash list` | List all saved stashes |
| `git stash pop` | Reapply the latest stash and remove it from the stash list |
| `git stash clear` | Delete all stashed entries |

---

## 6. Sharing, Syncing & Remotes

| Command | Description |
| ------- | ----------- |
| `git remote -v` | Show configured remote repository URLs |
| `git remote add origin <repo-url>` | Link local repo to a remote named `origin` |
| `git remote set-url origin <repo-url>` | Change an existing remote URL (e.g., HTTPS to SSH) |
| `git fetch` | Download remote updates without modifying local branches |
| `git pull` | Fetch and merge updates into the current branch |
| `git pull --rebase` | Fetch and rebase local commits cleanly on top of remote updates |
| `git push -u origin <branch>` | Push a branch and set upstream tracking (so `git push` works alone later) |
| `git push` | Push commits to the tracked remote branch |
| `git push origin --delete <branch>` | Delete a remote branch |

---

## 7. Inspection, Logs, Diffs & Tags

| Command | Description |
| ------- | ----------- |
| `git log` | View commit history |
| `git log --oneline --graph --decorate --all` | Compact visual tree of commits and branches |
| `git log --stat` | Show commits with changed files summary |
| `git show <commit>` | Inspect metadata and diff of a specific commit |
| `git diff` | Show unstaged changes in working tree |
| `git diff --staged` | Show changes currently staged for commit |
| `git diff <branch1>..<branch2>` | Compare changes between two branches |
| `git tag -a v1.0.0 -m "Release v1.0.0"` | Create an annotated version tag (`git push origin --tags` to push) |

---

## 8. GitHub CLI (`gh`) Quick Commands

| Command | Description |
| ------- | ----------- |
| `gh auth login` | Authenticate with your GitHub account from the terminal |
| `gh repo clone <owner>/<repo>` | Clone a GitHub repository cleanly |
| `gh pr create` | Create a Pull Request directly from the terminal |
| `gh repo view --web` | Open the current repository in your browser |
