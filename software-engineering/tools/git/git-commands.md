# Git commands quick reference

[Back to Git topic index](./README.md)

## Basics

| Command                           | Description                                                    |
| --------------------------------- | -------------------------------------------------------------- |
| `git status`                      | Show current branch and working-tree status.                   |
| `git add <file>`                  | Stage a specific file.                                         |
| `git add -A`                      | Stage all changes (new, modified, deleted).                    |
| `git add .`                       | Stage changes in the current directory and its subdirectories. |
| `git commit -m "message"`         | Commit staged changes.                                         |
| `git commit --amend`              | Modify the previous commit (message or staged changes).        |
| `git log --oneline`               | Show compact commit history.                                   |
| `git log --oneline --graph --all` | Visualize commit history across branches.                      |

## Branches

| Command                    | Description                        |
| -------------------------- | ---------------------------------- |
| `git branch`               | List local branches.               |
| `git branch -a`            | List local and remote branches.    |
| `git branch <name>`        | Create a branch.                   |
| `git switch <branch>`      | Switch branches.                   |
| `git switch -c <branch>`   | Create and switch to a new branch. |
| `git branch -d <branch>`   | Delete a merged local branch.      |
| `git branch -D <branch>`   | Force-delete a local branch.       |
| `git branch -m <new-name>` | Rename the current branch.         |

## Remote repositories

| Command                       | Description                                                 |
| ----------------------------- | ----------------------------------------------------------- |
| `git remote -v`               | Show remote URLs.                                           |
| `git fetch`                   | Fetch remote updates without merging.                       |
| `git fetch --prune`           | Fetch updates and remove stale remote-tracking branches.    |
| `git pull`                    | Fetch and integrate remote changes into the current branch. |
| `git pull origin main`        | Pull updates from `origin/main`.                            |
| `git push`                    | Push commits to the configured remote branch.               |
| `git push origin <branch>`    | Push a specific branch.                                     |
| `git push -u origin <branch>` | Push a new branch and set its upstream.                     |

## Comparing changes

| Command                                     | Description                                |
| ------------------------------------------- | ------------------------------------------ |
| `git diff`                                  | Show unstaged changes.                     |
| `git diff <file>`                           | Show unstaged changes in a specific file.  |
| `git diff --color-words`                    | Highlight changes at the word level.       |
| `git diff --staged`                         | Show staged changes.                       |
| `git diff main`                             | Compare the current branch against `main`. |
| `git diff main feature/login`               | Compare two branches.                      |
| `git diff main feature/login -- index.html` | Compare a specific file between branches.  |

## Merging

```
git switch main
git fetch origin
git pull origin main
git merge feature/login
```

| Command              | Description                             |
| -------------------- | --------------------------------------- |
| `git merge <branch>` | Merge a branch into the current branch. |
| `git merge --abort`  | Abort a merge in progress.              |

> Switch to the branch you want to merge **into** before running `git merge`.

## Undoing changes

| Command                       | Description                                                    |
| ----------------------------- | -------------------------------------------------------------- |
| `git restore <file>`          | Discard unstaged changes in a file.                            |
| `git restore .`               | Discard all unstaged changes in the current directory.         |
| `git restore --staged <file>` | Unstage a file without discarding its changes.                 |
| `git reset --soft HEAD~1`     | Undo the last commit, keeping changes staged.                  |
| `git reset HEAD~1`            | Undo the last commit, keeping changes unstaged.                |
| `git reset --hard HEAD~1`     | Undo the last commit and discard its changes. **Destructive.** |
| `git revert <commit>`         | Undo a commit by creating a new commit.                        |
| `git revert HEAD`             | Revert the latest commit.                                      |

> `git reset` rewrites local history. Be cautious when resetting commits that have already been pushed.
>
> `git revert` is generally safer for commits shared with others.

## Stash

| Command                       | Description                                                 |
| ----------------------------- | ----------------------------------------------------------- |
| `git stash`                   | Temporarily save unstaged and staged changes.               |
| `git stash push -m "message"` | Stash changes with a description.                           |
| `git stash list`              | List saved stashes.                                         |
| `git stash pop`               | Restore the latest stash and remove it from the stash list. |
| `git stash apply`             | Restore the latest stash without removing it.               |
| `git stash drop`              | Remove the latest stash.                                    |

## Tracking files

### `.gitignore`

Use `.gitignore` to exclude files and directories from Git tracking.

```
# Dependencies
node_modules/

# Environment variables
.env
.env.local

# Build output
dist/
.next/

# Logs
*.log
```

> `.gitignore` doesn't stop tracking files that are already tracked. To stop tracking a file without deleting it locally:
>
> `git rm --cached <file>`

## Configuration

| Command                                              | Description                    |
| ---------------------------------------------------- | ------------------------------ |
| `git config --global user.name "Your Name"`          | Set your Git username.         |
| `git config --global user.email "email@example.com"` | Set your Git email.            |
| `git config --global --list`                         | Show global Git configuration. |
| `git config --list`                                  | Show all Git configuration.    |

## Useful commands

| Command                    | Description                                                     |
| -------------------------- | --------------------------------------------------------------- |
| `git cherry-pick <commit>` | Apply a specific commit to the current branch.                  |
| `git show <commit>`        | Inspect a commit and its changes.                               |
| `git blame <file>`         | Show who last changed each line of a file.                      |
| `git reflog`               | Show recent HEAD movements; useful for recovering lost commits. |
| `git rm <file>`            | Remove a file and stage its deletion.                           |
| `git rm --cached <file>`   | Remove a file from tracking but keep it locally.                |

## Links

- [Git Handbook](https://git-scm.com/book/en/v2)

- [Git Documentation](https://git-scm.com/docs)

- [Git Ignore Documentation](https://git-scm.com/docs/gitignore)
