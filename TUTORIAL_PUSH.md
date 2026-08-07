# Tutorial Push ke GitHub (SSH)

## 1. Cek remote (sudah SSH atau belum)
```bash
git remote -v
```
Contoh output (sudah SSH):
```
origin	git@github.com:natedekaka/Pelengkap-Rapor.git (fetch)
origin	git@github.com:natedekaka/Pelengkap-Rapor.git (push)
```

## 2. Cek status perubahan
```bash
git status
```
- `nothing to commit, working tree clean` — tidak ada perubahan
- `modified: app/login.php` — ada file yang diubah, lanjut ke step 3

## 3. Tambah file yang diubah
```bash
git add .
```
Atau spesifik:
```bash
git add app/login.php
```

## 4. Commit
```bash
git commit -m "pesan commit kamu"
```

## 5. Push
```bash
git push origin master
```

### Satu baris (tambah + commit + push)
Jika sudah pernah `git add`, tinggal:
```bash
git commit -m "pesan" && git push origin master
```
