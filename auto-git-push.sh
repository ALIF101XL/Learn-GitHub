#!/usr/bin/env bash

#============================================
# AUTO GIT PUSH SCRIPT - ALIF101XL
# Untuk keperluan pribadi
#============================================

set -e  # Exit jika ada error

# Warna untuk output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function untuk print dengan warna
print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

#============================================
# 1. INPUT NAMA FOLDER
#============================================
print_info "Masukkan nama folder (contoh: my-project):"
read -p "Nama folder: " FOLDER_NAME

# Validasi nama folder
if [ -z "$FOLDER_NAME" ]; then
    print_error "Nama folder tidak boleh kosong!"
    exit 1
fi

# Cek apakah folder ada
if [ ! -d "$FOLDER_NAME" ]; then
    print_error "Folder '$FOLDER_NAME' tidak ditemukan!"
    exit 1
fi

print_success "Folder ditemukan: $FOLDER_NAME"

#============================================
# 2. MASUK KE FOLDER DAN CHMOD 777
#============================================
print_info "Navigasi ke folder dan mengatur permissions..."
cd "$FOLDER_NAME"

if [ $? -ne 0 ]; then
    print_error "Gagal navigasi ke folder!"
    exit 1
fi

chmod -R 777 . 2>/dev/null || true
print_success "Permissions sudah diset (chmod 777)"

#============================================
# 3. AUTO INPUT USERNAME
#============================================
USERNAME="USERANDA"
print_info "Username : $USERNAME"

GITHUB_TOKEN=TOKEN_ANDA_DISINI
print_info "Token : $TOKEN_ANDA_DISINI"

if [ -z "$GITHUB_TOKEN" ]; then
    print_error "Token tidak boleh kosong!"
    cd ..
    exit 1
fi

print_success "Token diterima"

#============================================
# 5. SETUP GIT CONFIGURATION GLOBAL
#============================================
print_info "Setup git configuration global..."

git config --global user.email "EmailAnda@gmail.com"
git config --global user.name "USERANDA"
git config --global init.defaultBranch main
git config --global pack.windowMemory "1000m"
git config --global pack.packSizeLimit "1000m"
git config --global pack.threads "5"
git config --global core.compression 5

print_success "Git configuration global selesai"

#============================================
# 6. OTOMATIS BUAT LINK REPO SESUAI NAMA FOLDER
#============================================
REPO_URL="https://${USERNAME}:${GITHUB_TOKEN}@github.com/${USERNAME}/${FOLDER_NAME}.git"
REPO_DISPLAY="https://github.com/${USERNAME}/${FOLDER_NAME}"

print_info "Repository URL: $REPO_DISPLAY"

#============================================
# 7. INISIALISASI GIT & PERSIAPAN
#============================================
print_info "Menjalankan git garbage collection..."
git gc

print_info "Inisialisasi git repository..."
git init

print_info "Menambahkan semua files..."
git add .

print_info "Membuat commit awal..."
git commit -m "Initial commit: $FOLDER_NAME" --allow-empty

#============================================
# 8. SET MAIN BRANCH DAN REMOTE
#============================================
print_info "Mengatur main branch..."
git branch -M main

print_info "Menambahkan remote origin..."
git remote remove origin 2>/dev/null || true  # Hapus jika sudah ada
git remote add origin "$REPO_URL"

#============================================
# 9. PUSH KE GITHUB
#============================================
print_info "Pushing ke GitHub repository..."
print_info "Repository: $REPO_DISPLAY"

if git push -u origin main 2>&1; then
    print_success "✓ Git push BERHASIL!"
    print_success "Repository tersedia di: $REPO_DISPLAY"
else
    print_error "Git push GAGAL!"
    print_error "Pastikan:"
    print_error "  1. Repository sudah ada di GitHub"
    print_error "  2. Token GitHub valid dan memiliki akses 'repo'"
    print_error "  3. Repository kosong atau repository dengan history yang sama"
    cd ..
    exit 1
fi

#============================================
# SELESAI
#============================================
echo ""
print_success "╔════════════════════════════════════════╗"
print_success "║   PROSES SELESAI DENGAN SUKSES!   ║"
print_success "╚════════════════════════════════════════╝"
echo ""
print_info "Folder: $FOLDER_NAME"
print_info "Repository: $REPO_DISPLAY"
print_info "Branch: main"
print_info ""
print_info "✓ Semua files sudah di-push ke GitHub"

cd ..
