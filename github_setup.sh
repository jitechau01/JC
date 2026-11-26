#!/usr/bin/env bash
# =====================================================================
#  GitHub setup for WSL Ubuntu: git, GitHub CLI, SSH key, login, checks
#  Prepared By: Jitendra Chauhan
#  Connect: +918368258062, jitechau01@gmail.com
#
#  Usage:
#    chmod +x github-setup.sh
#    ./github-setup.sh            # normal setup (keeps an existing SSH key)
#    ./github-setup.sh --reset    # trainer demo: log out, delete the local key, start fresh
# =====================================================================
set -euo pipefail

say()  { printf '\n\033[1;36m==> %s\033[0m\n' "$*"; }
ok()   { printf '\033[1;32m[OK]\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m[!]\033[0m %s\n' "$*"; }

KEY="$HOME/.ssh/id_ed25519"

key_on_github() {   # true if this laptop's public key is already on the GitHub account
  local keys
  keys="$(gh ssh-key list 2>/dev/null || true)"
  [[ "$keys" == *"$(awk '{print $2}' "$KEY.pub")"* ]]
}

# ---- 0. Optional reset ------------------------------------------------
if [[ "${1:-}" == "--reset" ]]; then
  say "Reset: logging out of GitHub CLI and removing the local SSH key"
  read -r -p "This deletes $KEY and logs out of gh. Type YES to continue: " ans
  [[ "$ans" == "YES" ]] || { echo "Cancelled."; exit 1; }
  gh auth logout -h github.com 2>/dev/null || true
  rm -f "$KEY" "$KEY.pub"
  git config --global --unset user.name  2>/dev/null || true
  git config --global --unset user.email 2>/dev/null || true
  warn "Also delete the old key on GitHub: Settings > SSH and GPG keys"
fi

# ---- 1. Your details --------------------------------------------------
say "Your details (used on every commit)"
read -r -p "Full name (e.g. Jitendra Chauhan): " GIT_NAME
read -r -p "Email used on your GitHub account: " GIT_EMAIL
[[ -n "$GIT_NAME" && "$GIT_EMAIL" == *@* ]] || { echo "Name and a valid email are required."; exit 1; }
read -r -p "Title for this laptop's SSH key [WSL-$(hostname)]: " KEY_TITLE
KEY_TITLE="${KEY_TITLE:-WSL-$(hostname)}"

# ---- 2. Install git, wslu, GitHub CLI ---------------------------------
say "Installing git and the browser helper (sudo password may be asked)"
sudo apt update
sudo apt install -y git wslu wget

grep -qxF 'export BROWSER=wslview' ~/.bashrc 2>/dev/null || echo 'export BROWSER=wslview' >> ~/.bashrc
export BROWSER=wslview

if ! command -v gh >/dev/null 2>&1; then
  say "Installing GitHub CLI from GitHub's package repository"
  sudo mkdir -p -m 755 /etc/apt/keyrings
  wget -qO- https://cli.github.com/packages/githubcli-archive-keyring.gpg \
    | sudo tee /etc/apt/keyrings/githubcli-archive-keyring.gpg > /dev/null
  sudo chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg
  echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" \
    | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
  sudo apt update && sudo apt install -y gh
fi
ok "$(git --version)"
ok "$(gh --version | head -1)"

# ---- 3. git identity and defaults --------------------------------------
say "Configuring git"
git config --global user.name  "$GIT_NAME"
git config --global user.email "$GIT_EMAIL"
git config --global init.defaultBranch main
git config --global core.autocrlf input
git config --global pull.rebase false
git config --global core.editor "code --wait"
git config --global --list | grep -E '^(user|init|core|pull)\.'

# ---- 4. SSH key ---------------------------------------------------------
say "SSH key"
mkdir -p ~/.ssh && chmod 700 ~/.ssh
if [[ -f "$KEY" ]]; then
  ok "Reusing existing key $KEY"
else
  ssh-keygen -t ed25519 -C "$GIT_EMAIL" -f "$KEY" -N ""
  ok "Created $KEY (no passphrase, classroom key)"
fi
chmod 600 "$KEY"

# ---- 5. GitHub login (SSH protocol, uploads the key) -------------------
say "GitHub login: a one-time code appears, press Enter, approve it in the browser"
echo "If the browser does not open, go to https://github.com/login/device in Windows and type the code."
if gh auth status -h github.com >/dev/null 2>&1; then
  ok "Already logged in to GitHub CLI"
  gh config set -h github.com git_protocol ssh
  if ! key_on_github; then
    warn "Adding this laptop's key to GitHub (approve the extra permission in the browser if asked)"
    gh auth refresh -h github.com -s admin:public_key
    gh ssh-key add "$KEY.pub" --title "$KEY_TITLE" || warn "Could not add the key automatically: add $KEY.pub at GitHub > Settings > SSH and GPG keys"
  fi
else
  gh auth login --hostname github.com --git-protocol ssh --web
  # make sure the key is on GitHub even if the upload prompt was skipped
  if ! key_on_github; then
    gh ssh-key add "$KEY.pub" --title "$KEY_TITLE" || warn "Could not add the key automatically: add $KEY.pub at GitHub > Settings > SSH and GPG keys"
  fi
fi

# ---- 6. Checks ----------------------------------------------------------
say "Checks"
gh auth status -h github.com || true
echo
SSH_OUT="$(ssh -o StrictHostKeyChecking=accept-new -T git@github.com 2>&1 || true)"
echo "$SSH_OUT"
if [[ "$SSH_OUT" == *"successfully authenticated"* ]]; then
  ok "SSH to GitHub works. Clone with: git clone git@github.com:<owner>/<repo>.git"
else
  warn "SSH test failed. Check GitHub > Settings > SSH and GPG keys, then run: ssh -T git@github.com"
  exit 1
fi
say "Done. Open a new terminal tab (or run: source ~/.bashrc)."

