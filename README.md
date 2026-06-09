# AUTO GIT PUSH SCRIPT - PANDUAN LENGKAP

Dua script untuk otomatis setup dan push ke GitHub dengan username & token ALIF101XL.

---

## ⚠️ KEAMANAN PENTING

**JANGAN PERNAH:**
- Hardcode token di dalam script
- Commit token ke repository
- Share token secara publik

**Token yang sudah di-share HARUS dihapus:**
1. Buka: https://github.com/settings/tokens
2. Hapus token lama
3. Buat token baru

---

## 📋 PERSIAPAN AWAL

### 1. Buat Token GitHub Baru
```bash
1. Buka https://github.com/settings/tokens
2. Click "Generate new token"
3. Pilih "Tokens (classic)"
4. Centang permission:
   ✓ repo (full control of private repositories)
   ✓ workflow
5. Generate & copy token baru Anda
```

### 2. Buat Folder Repository Kosong di GitHub
```bash
1. Buka https://github.com/new
2. Repository name: sesuai nama folder lokal Anda
3. Pilih "Private" (jika ingin private)
4. Jangan initialize README/gitignore
5. Create repository
```

### 3. Download Script
Download salah satu script di bawah ke folder Anda.

---

## 🚀 CARA PENGGUNAAN

### **METODE 1: Script dengan Prompt Token (AMAN)**

**File:** `auto-git-push.sh`

#### Setup:
```bash
# Buat executable
chmod +x auto-git-push.sh

# Jalankan
./auto-git-push.sh
```

#### Saat Dijalankan:
```
[INFO] Masukkan nama folder (contoh: my-project):
Nama folder: my-project

[INFO] Masukkan GitHub Personal Access Token:
[INFO] Token Anda akan disembunyikan saat typing
GitHub Token: [input tersembunyi]
```

**Keuntungan:**
- Token tidak tersimpan di file
- Token tidak visible di terminal history
- Aman untuk automation

---

### **METODE 2: Script dengan Environment Variables**

**File:** `auto-git-push-env.sh`

#### Setup:
```bash
# Buat executable
chmod +x auto-git-push-env.sh

# Jalankan dengan environment variable
GITHUB_TOKEN='ghp_xxxxxx...' ./auto-git-push-env.sh
```

**Atau set permanent:**
```bash
# Tambahkan ke ~/.bashrc atau ~/.zshrc
export GITHUB_TOKEN='ghp_xxxxxx...'

# Reload
source ~/.bashrc  # atau source ~/.zshrc

# Sekarang bisa langsung jalankan
./auto-git-push-env.sh
```

---

## 📋 FITUR YANG DILAKUKAN SCRIPT

Setiap script otomatis melakukan:

1. ✓ **Input nama folder** - Manual input
2. ✓ **Navigate ke folder** - `cd $folder`
3. ✓ **Chmod 777** - `chmod -R 777 .`
4. ✓ **Git config global** - Email, name, branch default
5. ✓ **Git garbage collection** - `git gc`
6. ✓ **Initialize repository** - `git init`
7. ✓ **Add all files** - `git add .`
8. ✓ **Initial commit** - Commit dengan nama folder
9. ✓ **Set main branch** - `git branch -M main`
10. ✓ **Add remote origin** - Otomatis generate URL
11. ✓ **Push ke GitHub** - `git push -u origin main`

---

## 🔧 CONTOH PENGGUNAAN LENGKAP

```bash
# 1. Siapkan folder project
mkdir my-awesome-project
cd my-awesome-project
echo "Hello World" > README.md
echo "print('test')" > main.py

# 2. Kembali ke parent folder
cd ..

# 3. Jalankan script
./auto-git-push.sh

# Output:
# [INFO] Masukkan nama folder (contoh: my-project):
# Nama folder: my-awesome-project
# [SUCCESS] Folder ditemukan: my-awesome-project
# ...
# [INFO] Masukkan GitHub Personal Access Token:
# GitHub Token: [input tersembunyi]
# ...
# [SUCCESS] Git push BERHASIL!
# [SUCCESS] Repository tersedia di: https://github.com/ALIF101XL/my-awesome-project
```

---

## 📊 KONFIGURASI GIT (Otomatis Diset)

Script mengatur konfigurasi global ini otomatis:

```bash
git config --global user.email "EmailAnda@gmail.com"
git config --global user.name "USERANDA"
git config --global init.defaultBranch main
git config --global pack.windowMemory "1000m"
git config --global pack.packSizeLimit "1000m"
git config --global pack.threads "5"
git config --global core.compression 5
```

**Jika ingin mengubah:**
```bash
# Edit manual
git config --global --edit

# Atau set langsung
git config --global user.email "email-baru@gmail.com"
git config --global user.name "nama-baru"
```

---

## 🐛 TROUBLESHOOTING

### Error: "Folder not found"
```bash
# Pastikan folder ada di directory yang sama dengan script
ls -la
# Atau gunakan full path
./auto-git-push.sh  # jalankan dari parent folder
```

### Error: "Repository not found"
```bash
# Pastikan:
1. Repository sudah dibuat di GitHub
2. Repository kosong (jangan ada file)
3. Token valid dan memiliki akses 'repo'

# Cek token:
echo $GITHUB_TOKEN
# Jika kosong, set ulang environment variable
```

### Error: "fatal: not a git repository"
```bash
# Ini normal saat pertama kali, script akan create git repo
# Jika error persist:
rm -rf .git
# Jalankan script lagi
```

### Error: "Permission denied"
```bash
# Buat script executable
chmod +x auto-git-push.sh
chmod +x auto-git-push-env.sh
```

---

## 🔐 BEST PRACTICES KEAMANAN

1. **Jangan commit token:**
   ```bash
   # Jika sudah kebetulan jadi, regenerate token
   # Buka: https://github.com/settings/tokens
   ```

2. **Gunakan environment variable:**
   ```bash
   # Lebih aman daripada hardcode
   export GITHUB_TOKEN='...'
   ```

3. **Batasi token permissions:**
   - ✓ repo (full control)
   - ✓ workflow
   - ✗ Jangan centang permissions yang tidak perlu

4. **Rotate token secara berkala:**
   - Delete token lama setiap 3 bulan
   - Generate token baru

5. **Monitor akses:**
   - Buka https://github.com/settings/tokens
   - Review token yang aktif

---

## 💡 TIPS & TRICKS

### Membuat alias untuk script:
```bash
# Tambahkan ke ~/.bashrc atau ~/.zshrc
alias git-push='~/path/to/auto-git-push.sh'

# Sekarang bisa jalankan dari mana saja
git-push
```

### Untuk multiple token:
```bash
# Buat .env file (jangan commit!)
cat > .env << 'EOF'
GITHUB_TOKEN='ghp_xxxxx...'
EOF

# Load saat run
source .env && ./auto-git-push-env.sh
```

### Check konfigurasi global saat ini:
```bash
git config --global --list
```

---

## 📝 CHANGELOG

**Version 1.0**
- Initial release
- Support for manual token input
- Support for environment variable
- Automatic repository URL generation
- Full git setup automation

---

## ❓ FAQ

**Q: Apakah token aman disimpan di `.bashrc`?**
A: Tidak ideal. Lebih baik gunakan `.env` file yang di-gitignore atau pass saat runtime.

**Q: Bisa digunakan di GitHub Actions?**
A: Ya, gunakan `GITHUB_TOKEN` yang disediakan GitHub Actions secara otomatis.

**Q: Bagaimana kalau repo sudah ada?**
A: Hapus `.git` folder terlebih dahulu atau push ke branch baru.

**Q: Script ini untuk macOS/Linux/Windows?**
A: Bash script, berfungsi di Linux/macOS. Windows gunakan WSL atau Git Bash.

---

## 🤝 SUPPORT

Jika ada masalah:
1. Cek error message
2. Lihat troubleshooting section
3. Verify GitHub credentials
4. Check folder permissions

---

**Created by:** ALIF101XL  
**For personal use only**  
**⚠️ Keep token safe and secure!**

*Baca Lagi :* [QUICK START](QUICKSTART.md)

##### *Follow Me :*

- [Twitt-X](https://x.com/ALIF101XL)
- [Instagram](https://instagram.com/alif101xl)
- [Facebook](https://facebook.com/ALIF101XL)
- [TikTok](https://tiktok.com/@alif101xl)
- [GitHub Pages](https://alif101xl.github.io)