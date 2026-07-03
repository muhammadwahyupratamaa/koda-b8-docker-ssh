# SSH Server dengan Docker

README ini berisi langkah-langkah membuat dan menjalankan SSH Server menggunakan Docker.

## 1. Build Docker Image

Masuk ke folder project yang berisi `Dockerfile`, lalu jalankan perintah berikut.

```bash
docker build . -t <nama_image> 
```

```
## 2. Cek Image

Pastikan image sudah berhasil dibuat.

```bash
docker images
```

## 3. Jalankan Container

Karena SSH dijalankan menggunakan **host network**, gunakan perintah berikut.

```bash
docker run --network host <nama_image>
```

Contoh:

```bash
docker run --network host ubuntu-ssh
```

## 4. Login ke SSH

Dockerfile menggunakan port **8080**, jadi gunakan port tersebut saat login.

```bash
ssh -i <lokasi_private_key> -p 8080 pra@localhost
```

Kalau diakses dari komputer lain, ganti `localhost` dengan IP komputer yang menjalankan Docker.

## Konfigurasi

Beberapa konfigurasi yang digunakan pada Dockerfile:

* User: `pra`
* Port SSH: `8080`
* Login menggunakan SSH Key
* Password Authentication dinonaktifkan
* Login sebagai root dinonaktifkan

Kalau semua langkah sudah benar, kamu akan berhasil masuk ke dalam container melalui SSH dan bisa menjalankan perintah Linux seperti biasa.
