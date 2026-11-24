# Git & GitHub Workflow

[Back to Git topic index](./README.md)

## Table of Contents

| #   | Section                                                                      | Description                                                   |
| --- | ---------------------------------------------------------------------------- | ------------------------------------------------------------- |
| 1   | [Daily Feature Development Workflow](#1-daily-feature-development-workflow)  | Complete workflow from creating a branch to merging a PR.     |
| 2   | [Git Fundamentals](#2-git-fundamentals)                                      | Working directory, staging area, commits, and Git concepts.   |
| 3   | [Repository Setup](#3-repository-setup)                                      | Clone repositories, configure Git, remotes, and `.gitignore`. |
| 4   | [Branch Management](#4-branch-management)                                    | Create, switch, rename, and delete branches.                  |
| 5   | [Pull Requests (GitHub)](#5-pull-requests-github)                            | PR workflow, reviews, and merge strategies.                   |
| 6   | [Syncing Changes](#6-syncing-changes)                                        | Fetch, pull, merge, and rebase.                               |
| 7   | [Comparing Changes](#7-comparing-changes)                                    | Compare files, commits, and branches.                         |
| 8   | [Undoing Changes](#8-undoing-changes)                                        | Restore, reset, and revert.                                   |
| 9   | [Temporary Changes (Git Stash)](#9-temporary-changes-git-stash)              | Temporarily save and restore unfinished work.                 |
| 10  | [Commit History](#10-commit-history)                                         | Inspect commits and visualise repository history.             |
| 11  | [Remote Branch Management](#11-remote-branch-management)                     | Push, delete, and clean up remote branches.                   |
| 12  | [File Permission Issues](#12-file-permission-issues)                         | Handle unwanted file permission changes.                      |
| 13  | [GitHub Pages Deployment](#13-github-pages-deployment)                       | Deploy static frontend applications.                          |
| 14  | [Releases and Tags](#14-releases-and-tags)                                   | Create and manage version tags.                               |
| 15  | [Recommended Professional Practices](#15-recommended-professional-practices) | Branch naming, commits, and team conventions.                 |
| 16  | [Quick Reference](#16-quick-reference)                                       | Frequently used Git commands in one place.                    |

---

# 1\. Daily Feature Development Workflow

This is the recommended workflow for everyday development when working with Git and GitHub.

## Workflow Overview

```
Update main
    |
    ↓
Create feature branch
    |
    ↓
Develop feature
    |
    ↓
Review changes
    |
    ↓
Stage and commit
    |
    ↓
Push feature branch
    |
    ↓
Create Pull Request
    |
    ↓
Code Review + CI Checks
    |
    ↓
Merge into main
    |
    ↓
Delete feature branch
```

## Step 1: Update main

Start by switching to the main branch:

```
git switch main
```

Download and integrate the latest changes:

```
git pull --ff-only origin main
```

This ensures your feature branch starts from the latest version of main.

## Step 2: Create a feature branch

```
git switch -c feature/user-auth
```

Use a descriptive branch name that explains what you're working on.

Examples:

```
feature/user-auth
feature/payment-flow
bugfix/login-error
refactor/auth-service
```

## Step 3: Develop your feature

Make your code changes.

Check the repository status:

```
git status
```

Review your modifications:

```
git diff
```

## Step 4: Stage changes

Stage all changes:

```
git add -A
```

Or stage a specific file:

```
git add filename.js
```

## Step 5: Commit changes

```
git commit -m "Add user authentication"
```

A commit creates a checkpoint in your local Git history.

Keep commits focused and descriptive.

## Step 6: Push your feature branch

For the first push:

```
git push -u origin feature/user-auth
```

The `-u` flag establishes an upstream tracking relationship.

For subsequent pushes, simply use:

```
git push
```

## Step 7: Create a Pull Request

Open GitHub and create a Pull Request:

```
feature/user-auth → main
```

A Pull Request allows your team to review your changes before merging them.

## Step 8: Review and merge

Before merging:

- Ensure CI checks pass.

- Address review comments.

- Resolve requested changes.

- Obtain the required approvals.

Once approved, merge the Pull Request into main.

## Step 9: Clean up

After the Pull Request has been merged:

```
git switch main
git pull --ff-only origin main
```

Delete your local feature branch:

```
git branch -d feature/user-auth
```

Delete the remote branch if GitHub hasn't already done so:

```
git push origin --delete feature/user-auth
```

**Important:** If your team uses Squash and Merge, Git may not recognise the local branch as merged. Verify that the PR was successfully merged and that you no longer need the branch before using `git branch -D`.

[↑ Back to Table of Contents](#table-of-contents)

---

# 2\. Git Fundamentals

Git has three main areas:

| Area              | Description                                    |
| ----------------- | ---------------------------------------------- |
| Working Directory | Where you modify project files.                |
| Staging Area      | Where you prepare changes for the next commit. |
| Repository        | Where Git stores committed changes.            |

## How Git Works

```
Working Directory
       |
       | git add
       ↓
  Staging Area
       |
       | git commit
       ↓
 Local Repository
       |
       | git push
       ↓
Remote Repository (GitHub)
```

## Important Concepts

- **Repository:** A project managed by Git.

- **Commit:** A snapshot of your project at a particular point in time.

- **Branch:** An independent line of development.

- **Remote:** A repository hosted somewhere else, such as GitHub.

- **Origin:** The conventional name for the default remote.

- **Pull Request:** A request to merge changes from one branch into another.

- **Merge:** Combines changes from different branches.

- **Rebase:** Replays commits onto another base commit.

[↑ Back to Table of Contents](#table-of-contents)

---

# 3\. Repository Setup

## Clone a Repository

Using SSH:

```
git clone git@github.com:user/repository.git
```

Using HTTPS:

```
git clone https://github.com/user/repository.git
```

Cloning downloads the repository and its Git history to your local machine.

## Check Remote Repositories

```
git remote -v
```

Example:

```
origin  git@github.com:user/project.git (fetch)
origin  git@github.com:user/project.git (push)
```

## Configure Git Identity

Set your global username:

```
git config --global user.name "Your Name"
```

Set your global email:

```
git config --global user.email "you@example.com"
```

Check your configuration:

```
git config --list
```

These settings determine the author information recorded in your commits.

## Configure .gitignore

A `.gitignore` file tells Git which untracked files and directories to ignore.

Example for a Node.js project:

```
# Dependencies
node_modules/

# Environment variables
.env
.env.*

# Logs
*.log

# Build output
dist/
.next/
build/

# Package manager files
.pnpm-store/

# Operating system files
.DS_Store

# Editor configuration
.vscode/
```

**Important:**`.gitignore` does not automatically stop tracking files that Git already tracks.

[↑ Back to Table of Contents](#table-of-contents)

---

# 4\. Branch Management

Branches allow you to develop features, fix bugs, and experiment without directly modifying the main development branch.

## List Branches

Local branches:

```
git branch
```

All branches, including remote branches:

```
git branch -a
```

## Create a Branch

Create and switch to a new branch:

```
git switch -c feature/login
```

Older equivalent:

```
git checkout -b feature/login
```

Prefer `git switch` for branch operations.

## Switch Branches

```
git switch main
```

Switch to an existing feature branch:

```
git switch feature/login
```

## Rename a Branch

Rename the current branch:

```
git branch -m feature/new-name
```

## Delete a Local Branch

Safely delete a merged branch:

```
git branch -d feature/login
```

Force-delete a branch:

```
git branch -D feature/login
```

Use `-D` carefully because it can delete a branch containing unmerged commits.

[↑ Back to Table of Contents](#table-of-contents)

---

# 5\. Pull Requests (GitHub)

A Pull Request (PR) is a request to merge changes from one branch into another.

## Typical Workflow

```
feature branch
      |
      ↓
Create Pull Request
      |
      ↓
Code Review
      |
      ↓
Address Feedback
      |
      ↓
CI Checks
      |
      ↓
Approve Pull Request
      |
      ↓
Merge into main
```

## Merge Strategies

GitHub supports several merge strategies.

### Squash and Merge

Combines all commits from the feature branch into a single commit on the target branch.

Before:

```
main:     A---B---C
                   \
feature:            D---E---F
```

After:

```
main:     A---B---C---S
```

Best for:

- Short-lived feature branches.

- Keeping main history clean.

- Grouping related changes into one commit.

### Rebase and Merge

Replays individual feature commits onto the target branch.

Before:

```
main:     A---B---C
                   \
feature:            D---E
```

After:

```
main:     A---B---C---D'---E'
```

Best for:

- Preserving individual commits.

- Maintaining linear history.

- Teams that prefer detailed commit histories.

### Create a Merge Commit

Combines branches while preserving their separate histories.

Before:

```
main:     A---B---C
                   \
feature:            D---E
```

After:

```
main:     A---B---C------M
                   \    /
                    D--E
```

Best for:

- Preserving feature branch history.

- Long-running branches.

- Release branches.

[↑ Back to Table of Contents](#table-of-contents)

---

# 6\. Syncing Changes

Git provides different commands for retrieving changes from remote repositories.

Understanding the difference between `fetch` and `pull` is important.

## Fetch

```
git fetch origin
```

Downloads new commits and remote branch information without modifying your current working branch.

Useful when you want to inspect remote changes before integrating them.

## Pull

```
git pull
```

Downloads remote changes and integrates them into your current branch.

By default, this generally performs:

```
git fetch
git merge
```

You can also configure pull to use rebase instead of merge.

## Update Your Feature Branch

Sometimes other developers merge changes into main while you're working on a feature.

First, fetch the latest remote changes:

```
git fetch origin
```

Switch to your feature branch:

```
git switch feature/login
```

Rebase your feature branch onto the latest main:

```
git rebase origin/main
```

This updates your feature branch using the latest main commits while keeping your feature commits on top.

Alternatively, merge main into your feature branch:

```
git merge origin/main
```

## Merge vs Rebase

| Merge                                    | Rebase                                         |
| ---------------------------------------- | ---------------------------------------------- |
| Combines branch histories.               | Replays commits on top of another branch.      |
| Can create a merge commit.               | Creates new commit hashes.                     |
| Preserves the original branch structure. | Produces a more linear history.                |
| Useful for shared branches.              | Useful for updating personal feature branches. |

**Important:** Avoid rebasing commits that other developers are already working on unless your team explicitly agrees to it.

[↑ Back to Table of Contents](#table-of-contents)

---

# 7\. Comparing Changes

Git provides several commands for inspecting modifications.

## Unstaged Changes

```
git diff
```

Shows changes that haven't been staged.

## Specific File

```
git diff index.html
```

## Word-Level Comparison

```
git diff --color-words index.html
```

## Staged Changes

```
git diff --staged
```

Shows changes that will be included in the next commit.

## Compare Two Branches

```
git diff main feature/login
```

Compares the two branch tips.

To see the changes introduced by a feature branch since it diverged from main:

```
git diff main...feature/login
```

The three-dot syntax is particularly useful when reviewing the changes a feature branch would introduce in a Pull Request.

[↑ Back to Table of Contents](#table-of-contents)

---

# 8\. Undoing Changes

Git provides several ways to undo mistakes.

The correct command depends on whether changes are unstaged, staged, committed, or already pushed.

## Discard Unstaged Changes

```
git restore filename.js
```

Discards local modifications to a file.

**Warning:** This permanently removes the unstaged changes.

## Unstage a File

```
git restore --staged filename.js
```

Removes a file from the staging area without deleting its modifications.

## Undo the Latest Commit but Keep Changes

Keep changes staged:

```
git reset --soft HEAD~1
```

Keep changes but unstage them:

```
git reset HEAD~1
```

## Revert a Commit

```
git revert <commit-hash>
```

Creates a new commit that reverses the changes introduced by an existing commit.

Recommended when:

- The commit has already been pushed.

- Other developers may have pulled the commit.

- You're working on a shared branch.

## Reset to a Previous Commit

```
git reset --hard <commit-hash>
```

Moves the current branch back to a previous commit and discards tracked working-tree changes.

**Warning:** This can permanently destroy local work. Avoid using it on shared branches.

## Which Command Should I Use?

| Situation                               | Command                         |
| --------------------------------------- | ------------------------------- |
| Discard unstaged changes                | `git restore filename`          |
| Unstage a file                          | `git restore --staged filename` |
| Undo last commit, keep staged changes   | `git reset --soft HEAD~1`       |
| Undo last commit, keep unstaged changes | `git reset HEAD~1`              |
| Safely reverse a pushed commit          | `git revert <hash>`             |
| Completely reset local changes          | `git reset --hard <hash>`       |

[↑ Back to Table of Contents](#table-of-contents)

---

# 9\. Temporary Changes (Git Stash)

Stash temporarily saves uncommitted changes so you can switch branches without committing unfinished work.

## Save Changes

```
git stash
```

Include untracked files:

```
git stash -u
```

## List Stashes

```
git stash list
```

## Restore Latest Stash

```
git stash apply
```

Restores changes but keeps the stash entry.

## Restore and Remove Latest Stash

```
git stash pop
```

Restores changes and removes the stash entry if the application succeeds.

## Delete a Stash

```
git stash drop
```

Useful when you need to quickly switch branches or temporarily put unfinished work aside.

[↑ Back to Table of Contents](#table-of-contents)

---

# 10\. Commit History

Git provides commands to inspect your repository's history.

## Compact History

```
git log --oneline
```

## Detailed History

```
git log
```

## Visual Branch History

```
git log --oneline --graph --all
```

## Show a Specific Commit

```
git show <commit-hash>
```

Displays the commit information and its changes.

[↑ Back to Table of Contents](#table-of-contents)

---

# 11\. Remote Branch Management

Remote branches represent branches stored on remote repositories such as GitHub.

## Push a New Branch

```
git push -u origin feature/login
```

The `-u` flag establishes an upstream tracking relationship.

After setting the upstream:

```
git push
git pull
```

Git knows which remote branch to use.

## Delete a Remote Branch

```
git push origin --delete feature/login
```

## Remove Stale Remote References

```
git fetch --prune
```

Removes local references to remote branches that no longer exist on the remote repository.

[↑ Back to Table of Contents](#table-of-contents)

---

# 12\. File Permission Issues

Sometimes Git detects file permission changes that you didn't intentionally make.

On Linux, Git tracks executable permissions.

If you want Git to ignore file permission changes:

For the current repository:

```
git config core.filemode false
```

Globally:

```
git config --global core.filemode false
```

Use this only when permission changes are creating unwanted modifications.

[↑ Back to Table of Contents](#table-of-contents)

---

# 13\. GitHub Pages Deployment

GitHub Pages can host static frontend applications.

For frontend projects that generate a `dist` directory:

Build the project:

```
npm run build
```

One deployment approach is to publish the build directory using a `gh-pages` branch.

If using Git subtree deployment, the build output must be committed to Git:

```
git add dist
git commit -m "Deploy website"
git subtree push --prefix dist origin gh-pages
```

You can create a package script:

```
{
  "scripts": {
    "deploy": "git subtree push --prefix dist origin gh-pages"
  }
}
```

Deploy using:

```
npm run deploy
```

**Note:** This is one deployment approach. For modern frontend applications, GitHub Actions is generally preferable because it can build and deploy the application automatically without committing build output to your main branch.

[↑ Back to Table of Contents](#table-of-contents)

---

# 14\. Releases and Tags

Tags mark specific commits, commonly used for releases and production versions.

## Create a Tag

```
git tag v1.0.0
```

## Create an Annotated Tag

```
git tag -a v1.0.0 -m "Release version 1.0.0"
```

Annotated tags are recommended for releases because they include metadata and a message.

## List Tags

```
git tag
```

## Push a Specific Tag

```
git push origin v1.0.0
```

## Push All Tags

```
git push origin --tags
```

Useful for:

- Version releases.

- Production deployments.

- Tracking released versions.

- Rollback references.

[↑ Back to Table of Contents](#table-of-contents)

---

# 15\. Recommended Professional Practices

## Branch Naming Conventions

Use descriptive names that communicate the purpose of the branch.

| Prefix      | Purpose                 | Example                 |
| ----------- | ----------------------- | ----------------------- |
| `feature/`  | New functionality       | `feature/user-auth`     |
| `bugfix/`   | Bug fixes               | `bugfix/login-error`    |
| `hotfix/`   | Urgent production fixes | `hotfix/security-patch` |
| `refactor/` | Code restructuring      | `refactor/auth-service` |
| `docs/`     | Documentation changes   | `docs/api-guide`        |

## Commit Message Conventions

Prefer:

```
Add password reset flow
Fix mobile navigation issue
Update API validation
Refactor authentication service
```

Avoid:

```
changes
fix
update stuff
```

For larger teams, consider adopting Conventional Commits:

```
feat: add user authentication
fix: resolve login validation error
refactor: simplify auth middleware
docs: update installation guide
test: add user service tests
```

## Team Collaboration Practices

- Avoid committing directly to `main`.

- Use feature branches for development.

- Create Pull Requests for code changes.

- Require code reviews before merging.

- Run automated tests before merging.

- Keep branches short-lived.

- Keep commits focused and meaningful.

- Pull the latest changes before starting new work.

- Protect important branches.

- Never commit secrets, passwords, or API keys.

- Use `.gitignore` appropriately.

[↑ Back to Table of Contents](#table-of-contents)

---

# 16\. Quick Reference

## Daily Workflow

```
# Update main
git switch main
git pull --ff-only origin main

# Create feature branch
git switch -c feature/name

# Check changes
git status
git diff

# Stage and commit
git add -A
git commit -m "message"

# Push
git push -u origin feature/name
```

## Branch Management

```
git branch
git branch -a

git switch main
git switch -c feature/name

git branch -d feature/name
```

## Remote Synchronization

```
git fetch origin
git pull --ff-only
git push

git push -u origin feature/name
git fetch --prune
```

## Branch Integration

```
git merge branch-name
git rebase origin/main
```

## Comparing Changes

```
git diff
git diff --staged
git diff main...feature/name
```

## Undoing Changes

```
git restore filename
git restore --staged filename

git reset --soft HEAD~1
git revert <commit-hash>
```

## Temporary Changes

```
git stash
git stash list
git stash pop
```

## Commit History

```
git log --oneline
git log --oneline --graph --all
git show <commit-hash>
```

## Remote Branch Cleanup

```
git branch -d feature/name
git push origin --delete feature/name
```

## Repository Configuration

```
git remote -v
git config --list
```

[↑ Back to Table of Contents](#table-of-contents)

---

**Remember:**`main` contains integrated project code, feature branches contain individual changes, commits save your work locally, pushes upload commits to GitHub, and Pull Requests allow your team to review and merge changes.
