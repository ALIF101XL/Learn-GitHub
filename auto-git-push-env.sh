#!/usr/bin/env bash

#============================================
# AUTO GIT PUSH SCRIPT (ENV VERSION)
# Menggunakan environment variables untuk token
#============================================

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

print_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
print_success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
print_error() { echo -e "${RED}[ERROR]${NC} $1"; }
print_warning() { echo -e "${YELLOW}[WARNING]${NC} $1"; }

#============================================
# 1. CEK ENVIRONMENT VARIABLE
#============================================
if [ -z "$GITHUB_TOKEN" ]; then
    print_error "GITHUB_TOKEN environment variable tidak ditemukan!"
    print_info "Set token dengan perintah:"
    print_info "  export GITHUB_TOKEN='ghp_xxxxx...'"
    print_info "Atau jalankan:"
    print_info "  GITHUB_TOKEN='ghp_xxxxx...' ./auto-git-push-env.sh"
    exit 1
fi

USERNAME="USERANDA"
print_success "Environment variable GITHUB_TOKEN ditemukan"

#============================================
# 2. INPUT NAMA FOLDER
#============================================
print_info "Masukkan nama folder:"
read -p "Nama folder: " FOLDER_NAME

if [ -z "$FOLDER_NAME" ]; then
    print_error "Nama folder tidak boleh kosong!"
    exit 1
fi

if [ ! -d "$FOLDER_NAME" ]; then
    print_error "Folder '$FOLDER_NAME' tidak ditemukan!"
    exit 1
fi

print_success "Folder ditemukan: $FOLDER_NAME"

#============================================
# 3. MASUK KE FOLDER DAN CHMOD 777
#============================================
print_info "Navigasi ke folder dan mengatur permissions..."
cd "$FOLDER_NAME"

chmod -R 777 . 2>/dev/null || true
print_success "Permissions sudah diset (chmod 777)"

#============================================
# 4. SETUP GIT
#============================================
print_info "Setup git configuration..."

git config --global user.email "EmailAnda@gmail.com"
git config --global user.name "USERANDA"
git config --global init.defaultBranch main
git config --global pack.windowMemory "1000m"
git config --global pack.packSizeLimit "1000m"
git config --global pack.threads "5"
git config --global core.compression 5

#============================================
# 5. PREPARE GIT REPOSITORY
#============================================
REPO_URL="https://${USERNAME}:${GITHUB_TOKEN}@github.com/${USERNAME}/${FOLDER_NAME}.git"
REPO_DISPLAY="https://github.com/${USERNAME}/${FOLDER_NAME}"

print_info "Repository: $REPO_DISPLAY"

git gc
git init
git add .
git commit -m "Initial commit: $FOLDER_NAME" --allow-empty
git branch -M main

git remote remove origin 2>/dev/null || true
git remote add origin "$REPO_URL"

#============================================
# 6. PUSH KE GITHUB
#============================================
print_info "Pushing ke GitHub..."

if git push -u origin main 2>&1; then
    print_success "Git push BERHASIL!"
    print_success "Repository: $REPO_DISPLAY"
else
    print_error "Git push GAGAL!"
    cd ..
    exit 1
fi

cd ..
print_success "SELESAI!"
