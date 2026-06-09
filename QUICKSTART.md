# 🚀 QUICK REFERENCE GUIDE - AUTO GIT PUSH

## 📦 Files Included

| File | Purpose |
|------|---------|
| `auto-git-push.sh` | Script utama - prompt token saat run |
| `auto-git-push-env.sh` | Script - gunakan env variable |
| `setup.sh` | Helper - setup environment & permissions |
| `README.md` | Dokumentasi lengkap |
| `.env.example` | Template untuk .env file |
| `QUICKSTART.md` | File ini - quick reference |

---

## ⚡ QUICK START (3 LANGKAH)

### 1️⃣ Persiapkan
```bash
# Download/copy script ke folder
chmod +x *.sh

# Buat repository kosong di GitHub
# https://github.com/new
# (jangan initialize dengan README)
```

### 2️⃣ Setup Folder Project
```bash
# Buat folder project
mkdir my-project
cd my-project

# Tambah beberapa file
echo "# My Project" > README.md
echo "print('hello')" > main.py

# Kembali ke parent folder (PENTING!)
cd ..
```

### 3️⃣ Jalankan Script
```bash
# Metode 1: Prompt token (RECOMMENDED)
./auto-git-push.sh

# Metode 2: Dengan environment variable
GITHUB_TOKEN='ghp_xxxxx...' ./auto-git-push-env.sh

# Metode 3: Dari .env file
source .env && ./auto-git-push-env.sh
```

---

## 🔑 MENDAPAT GITHUB TOKEN

1. Buka: https://github.com/settings/tokens
2. "Generate new token" → "Tokens (classic)"
3. Centang: ✓ repo, ✓ workflow
4. Copy token ke tempat aman

**⚠️ PENTING:**
- Token tidak boleh di-share
- Jangan hardcode di file
- Jika exposed → delete & buat baru

---

## 📝 METODE SETUP

### Metode A: Prompt (PALING AMAN)
```bash
./auto-git-push.sh
# Script akan prompt untuk token & folder name
```
✅ Pro: Token tidak tersimpan di file  
❌ Con: Harus input setiap kali

### Metode B: Environment Variable
```bash
export GITHUB_TOKEN='ghp_xxxxx...'
./auto-git-push-env.sh
```
✅ Pro: Bisa diautomasi  
❌ Con: Token di environment memory

### Metode C: .env File (PRAKTIS)
```bash
# Setup (hanya sekali)
./setup.sh  # Pilih opsi 3

# Jalankan (dengan .env)
source .env && ./auto-git-push-env.sh
```
✅ Pro: Mudah dipakai berulang kali  
⚠️ HATI: Tambah `.env` ke `.gitignore`!

### Metode D: Setup Permanent (BASH/ZSH)
```bash
# Setup (hanya sekali)
./setup.sh  # Pilih opsi 1 atau 2

# Setelah itu bisa langsung
./auto-git-push-env.sh
```
✅ Pro: Termudah  
⚠️ HATI: Token di shell config

---

## 🎯 WORKFLOW LENGKAP

```bash
# 1. Buat folder & file
mkdir my-awesome-project
cd my-awesome-project
echo "Hello" > README.md
cd ..

# 2. Setup (pilih satu metode)
# Opsi A:
./auto-git-push.sh

# Opsi B:
export GITHUB_TOKEN='ghp_xxxxx...'
./auto-git-push-env.sh

# 3. Selesai! 
# Script otomatis:
# ✓ chmod 777 folder
# ✓ git init & setup
# ✓ add semua files
# ✓ commit & push
```

---

## 🐛 TROUBLESHOOTING

| Error | Solusi |
|-------|--------|
| Permission denied | `chmod +x *.sh` |
| Folder not found | Jalankan dari parent folder |
| Token not found | Set env variable atau gunakan prompt |
| Repository not found | Buat kosong di GitHub dulu |
| Branch mismatch | Pastikan main branch default |

---

## 🔒 KEAMANAN CHECKLIST

- [ ] Token dibuat dari https://github.com/settings/tokens
- [ ] Token memiliki permission: repo, workflow
- [ ] .env file ada di .gitignore
- [ ] Tidak ada hardcoded token di file
- [ ] Token tidak pernah di-commit
- [ ] Repository tujuan kosong & siap

---

## 💾 COMMAND REFERENCE

```bash
# Membuat executable
chmod +x auto-git-push.sh

# Setup dengan wizard
./setup.sh

# Jalankan script utama
./auto-git-push.sh

# Jalankan dengan env var
GITHUB_TOKEN='...' ./auto-git-push-env.sh

# Dari .env file
source .env && ./auto-git-push-env.sh

# Lihat token yg aktif
echo $GITHUB_TOKEN

# Set permanent (bash)
echo "export GITHUB_TOKEN='...'" >> ~/.bashrc
source ~/.bashrc

# Set permanent (zsh)
echo "export GITHUB_TOKEN='...'" >> ~/.zshrc
source ~/.zshrc
```

---

## 📊 SCRIPT FLOW DIAGRAM

```
┌─────────────────────────────────────┐
│  INPUT NAMA FOLDER                  │
└────────────┬────────────────────────┘
             ↓
┌─────────────────────────────────────┐
│  NAVIGATE & CHMOD 777               │
└────────────┬────────────────────────┘
             ↓
┌─────────────────────────────────────┐
│  GIT CONFIG (email, name, etc)      │
└────────────┬────────────────────────┘
             ↓
┌─────────────────────────────────────┐
│  GIT INIT & ADD FILES               │
└────────────┬────────────────────────┘
             ↓
┌─────────────────────────────────────┐
│  GIT COMMIT                         │
└────────────┬────────────────────────┘
             ↓
┌─────────────────────────────────────┐
│  GIT REMOTE ADD ORIGIN              │
│  (URL auto-generated)               │
└────────────┬────────────────────────┘
             ↓
┌─────────────────────────────────────┐
│  GIT PUSH -u ORIGIN MAIN            │
└────────────┬────────────────────────┘
             ↓
┌─────────────────────────────────────┐
│  ✓ SELESAI!                         │
│  Repository available di GitHub     │
└─────────────────────────────────────┘
```

---

## 🎯 CONTOH REAL-WORLD

```bash
# Scenario: Push project python ke GitHub

# 1. Buat project
mkdir my-python-app
cd my-python-app
cat > main.py << 'EOF'
print("Hello World")
EOF
cat > requirements.txt << 'EOF'
requests==2.28.0
EOF
cd ..

# 2. Buat empty repo di GitHub
# https://github.com/new → my-python-app

# 3. Jalankan script
./auto-git-push.sh

# Output:
# [INFO] Masukkan nama folder:
# Nama folder: my-python-app
# [INFO] Masukkan GitHub Personal Access Token:
# GitHub Token: [input tersembunyi]
# [SUCCESS] Git push BERHASIL!
# [SUCCESS] Repository tersedia di: https://github.com/ALIF101XL/my-python-app

# 4. Selesai! Cek di GitHub
```

---

## 📞 NEED HELP?

- Baca `README.md` untuk dokumentasi lengkap
- Jalankan `./setup.sh` untuk interactive setup
- Check GitHub token: https://github.com/settings/tokens

---

**Version:** 1.0  
**Created:** 2024  
**Author:** ALIF101XL  
**Usage:** Personal use only  
**License:** Private

⚠️ **REMEMBER:** Keep your token safe & secret! 🔐

##### *Follow Me :*

- [Twitt-X](https://x.com/ALIF101XL)
- [Instagram](https://instagram.com/alif101xl)
- [Facebook](https://facebook.com/ALIF101XL)
- [TikTok](https://tiktok.com/@alif101xl)
- [GitHub Pages](https://alif101xl.github.io)