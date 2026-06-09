#!/usr/bin/env bash

#============================================
# SETUP HELPER - Auto Git Push Scripts
# Membantu setup environment & permissions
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

echo ""
echo "╔═══════════════════════════════════════════════════════════╗"
echo "║  SETUP HELPER - AUTO GIT PUSH SCRIPTS                    ║"
echo "║  Bantuan setup untuk automation yang aman dan mudah      ║"
echo "╚═══════════════════════════════════════════════════════════╝"
echo ""

#============================================
# 1. BUAT EXECUTABLE
#============================================
print_info "Membuat script executable..."

if [ -f "auto-git-push.sh" ]; then
    chmod +x auto-git-push.sh
    print_success "auto-git-push.sh sekarang executable"
else
    print_warning "auto-git-push.sh tidak ditemukan"
fi

if [ -f "auto-git-push-env.sh" ]; then
    chmod +x auto-git-push-env.sh
    print_success "auto-git-push-env.sh sekarang executable"
else
    print_warning "auto-git-push-env.sh tidak ditemukan"
fi

#============================================
# 2. MENU SETUP
#============================================
echo ""
print_info "Pilih metode setup:"
echo ""
echo "  1) Setup Environment Variable (.bashrc)"
echo "  2) Setup Environment Variable (.zshrc)"
echo "  3) Buat .env file (untuk reference)"
echo "  4) Hanya buat executable (skip env setup)"
echo "  5) Exit"
echo ""

read -p "Pilihan (1-5): " CHOICE

case $CHOICE in

#============================================
# SETUP BASHRC
#============================================
1)
    print_info "Setup GITHUB_TOKEN di ~/.bashrc"
    echo ""
    print_warning "Siapkan GitHub token Anda!"
    print_info "Dapatkan di: https://github.com/settings/tokens"
    echo ""
    read -sp "Masukkan GitHub token: " GITHUB_TOKEN
    echo ""
    
    if [ -z "$GITHUB_TOKEN" ]; then
        print_error "Token kosong!"
        exit 1
    fi
    
    # Backup bashrc
    if [ -f ~/.bashrc ]; then
        cp ~/.bashrc ~/.bashrc.backup
        print_info "Backup ~/.bashrc dibuat (~/.bashrc.backup)"
    fi
    
    # Add ke bashrc jika belum ada
    if grep -q "GITHUB_TOKEN=" ~/.bashrc 2>/dev/null; then
        print_warning "GITHUB_TOKEN sudah ada di ~/.bashrc"
        print_info "Menghapus token lama..."
        sed -i '' '/GITHUB_TOKEN=/d' ~/.bashrc 2>/dev/null || sed -i '/GITHUB_TOKEN=/d' ~/.bashrc
    fi
    
    # Tambah token baru
    echo "" >> ~/.bashrc
    echo "# GitHub token untuk auto-git-push scripts" >> ~/.bashrc
    echo "export GITHUB_TOKEN='$GITHUB_TOKEN'" >> ~/.bashrc
    
    print_success "Token ditambahkan ke ~/.bashrc"
    print_info "Jalankan: source ~/.bashrc"
    print_info "Atau restart terminal Anda"
    ;;

#============================================
# SETUP ZSHRC
#============================================
2)
    print_info "Setup GITHUB_TOKEN di ~/.zshrc"
    echo ""
    print_warning "Siapkan GitHub token Anda!"
    print_info "Dapatkan di: https://github.com/settings/tokens"
    echo ""
    read -sp "Masukkan GitHub token: " GITHUB_TOKEN
    echo ""
    
    if [ -z "$GITHUB_TOKEN" ]; then
        print_error "Token kosong!"
        exit 1
    fi
    
    # Backup zshrc
    if [ -f ~/.zshrc ]; then
        cp ~/.zshrc ~/.zshrc.backup
        print_info "Backup ~/.zshrc dibuat (~/.zshrc.backup)"
    fi
    
    # Add ke zshrc jika belum ada
    if grep -q "GITHUB_TOKEN=" ~/.zshrc 2>/dev/null; then
        print_warning "GITHUB_TOKEN sudah ada di ~/.zshrc"
        print_info "Menghapus token lama..."
        sed -i '' '/GITHUB_TOKEN=/d' ~/.zshrc 2>/dev/null || sed -i '/GITHUB_TOKEN=/d' ~/.zshrc
    fi
    
    # Tambah token baru
    echo "" >> ~/.zshrc
    echo "# GitHub token untuk auto-git-push scripts" >> ~/.zshrc
    echo "export GITHUB_TOKEN='$GITHUB_TOKEN'" >> ~/.zshrc
    
    print_success "Token ditambahkan ke ~/.zshrc"
    print_info "Jalankan: source ~/.zshrc"
    print_info "Atau restart terminal Anda"
    ;;

#============================================
# BUAT .ENV FILE
#============================================
3)
    print_info "Membuat .env file"
    echo ""
    print_warning "Siapkan GitHub token Anda!"
    print_info "Dapatkan di: https://github.com/settings/tokens"
    echo ""
    read -sp "Masukkan GitHub token: " GITHUB_TOKEN
    echo ""
    
    if [ -z "$GITHUB_TOKEN" ]; then
        print_error "Token kosong!"
        exit 1
    fi
    
    # Buat .env file
    cat > .env << EOF
# GitHub Token untuk Auto Git Push Scripts
# JANGAN COMMIT FILE INI KE REPOSITORY!
GITHUB_TOKEN='$GITHUB_TOKEN'
EOF
    
    chmod 600 .env  # Read/write hanya owner
    
    print_success ".env file dibuat"
    print_info "Cara pakai:"
    print_info "  source .env && ./auto-git-push-env.sh"
    print_warning "PENTING: Tambahkan .env ke .gitignore!"
    
    # Tambah ke gitignore
    if [ -f .gitignore ]; then
        if ! grep -q "^.env$" .gitignore; then
            echo ".env" >> .gitignore
            print_success ".env ditambahkan ke .gitignore"
        fi
    else
        echo ".env" > .gitignore
        print_success ".gitignore dibuat dengan .env"
    fi
    ;;

#============================================
# HANYA EXECUTABLE
#============================================
4)
    print_info "Setup selesai - hanya membuat scripts executable"
    print_info "Gunakan metode: ./auto-git-push.sh"
    print_info "(akan prompt untuk token saat dijalankan)"
    ;;

#============================================
# EXIT
#============================================
5)
    print_info "Dibatalkan"
    exit 0
    ;;

*)
    print_error "Pilihan tidak valid!"
    exit 1
    ;;

esac

#============================================
# SUMMARY
#============================================
echo ""
echo "╔═══════════════════════════════════════════════════════════╗"
echo "║  SETUP SELESAI! 🎉                                       ║"
echo "╚═══════════════════════════════════════════════════════════╝"
echo ""

print_info "Langkah selanjutnya:"
echo ""
echo "  1. Buat repository kosong di: https://github.com/new"
echo "  2. Siapkan folder project Anda"
echo "  3. Jalankan:"
echo "       ./auto-git-push.sh"
echo "     atau"
echo "       source .env && ./auto-git-push-env.sh"
echo ""

print_info "Dokumentasi lengkap ada di README.md"
echo ""
print_warning "⚠️  Jangan lupa keep token aman & secret!"
echo ""
