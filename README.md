# skills

Plugin Claude Code berisi skill untuk alur kerja harian, dari perencanaan projek sampai pull request. Pertanyaan diajukan lewat popup pilihan, bukan daftar yang harus dijawab dengan mengetik.

| Perintah | Fungsi |
| --- | --- |
| `/virgiawanly:plan-project` | Interview lengkap, lalu buat PRD, arsitektur, standar, spec, dan roadmap |
| `/virgiawanly:pick-task` | Cari dan pilih satu task, bahas, lalu mulai |
| `/virgiawanly:discuss` | Diskusi rancangan lewat popup sebelum menulis kode |
| `/virgiawanly:run-testenv` | `start` / `stop` lingkungan uji terpisah untuk PR atau issue |
| `/virgiawanly:write-commit` | Saran commit message lewat popup, lalu salin ke clipboard |
| `/virgiawanly:open-pr` | Sinkronkan docs, commit, konfirmasi, lalu buat PR |
| `/virgiawanly:save-session` | Simpan progres sebagai dokumen handoff di folder temporary OS |
| `/virgiawanly:resume-session` | Lanjutkan dari handoff terakhir |

## Pasang

```sh
claude plugin marketplace add virgiawanly/skills
claude plugin install virgiawanly@skills
```

`pick-task` dan `open-pr` memakai [GitHub CLI](https://cli.github.com) (`gh`) untuk issue dan pull request.

## Mengembangkan

Clone repo ini, lalu tambahkan foldernya sebagai marketplace:

```sh
claude plugin marketplace add ./skills
claude plugin install virgiawanly@skills
```

Setelah mengubah skill, jalankan `/reload-plugins` atau buka sesi baru.

## Kredit

Terinspirasi oleh [mattpocock/skills](https://github.com/mattpocock/skills).
