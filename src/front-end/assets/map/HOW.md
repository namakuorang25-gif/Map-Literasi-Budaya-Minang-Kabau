# Menambahkan pin pada peta

Pin ditambahkan sebagai data tempat di
`src/database/repositories/places.js`. Setiap tempat yang memiliki `latitude`
dan `longitude` akan tampil sebagai marker model 3D Rumah Gadang pada peta
detail kabupaten/kota. Peta provinsi tetap hanya menampilkan batas wilayah.

## Langkah

1. Pastikan slug wilayah ada di `src/database/repositories/regions.js`.
2. Tambahkan objek tempat ke array `places` di
   `src/database/repositories/places.js`.
3. Isi koordinat lintang dan bujur dalam derajat desimal. Untuk Sumatera Barat,
   lintang biasanya bernilai negatif dan bujur positif.
4. Jalankan aplikasi, buka halaman wilayah yang sesuai, lalu klik marker untuk
   memastikan nama, ringkasan, dan tautan detailnya benar.

Contoh berikut hanya menunjukkan format data; koordinatnya bukan lokasi tempat
yang nyata.

```js
{
	id: 22,
	regionSlug: 'padang',
	slug: 'museum-contoh',
	name: 'Nama Tempat',
	categorySlug: 'budaya',
	categoryName: 'Budaya',
	summary: 'Informasi singkat yang muncul saat marker ditekan.',
	description: 'Informasi lengkap tempat.',
	latitude: -0.123456,
	longitude: 100.123456,
	coordinateSource: 'https://www.openstreetmap.org/'
}
```

## Ketentuan

- `regionSlug` harus sama persis dengan slug wilayah di
  `src/database/repositories/regions.js`.
- `slug` dipakai untuk alamat halaman detail dan harus unik dalam wilayahnya.
- `id` harus unik di antara entri tempat lainnya.
- Isi `latitude` dan `longitude` dengan koordinat lokasi pin yang sebenarnya;
  entri tanpa keduanya tidak akan ditampilkan di peta.
- `coordinateSource` bersifat opsional. Jika diisi, tautannya ditampilkan pada
  popup sebagai sumber koordinat.
- Kategori bawaan adalah `wisata`, `budaya`, dan `kuliner`. Untuk kategori
  lain, tambahkan slug dan nama kategorinya pada array `categories` di
  `places.js`.
- Marker memakai gambar Rumah Gadang hasil render dari aset model 3D di
  `static/icons3d/rumah-gadang-marker.png`. Ubah `icon.src` di
  `src/front-end/components/peta/RegionMap.svelte` jika ingin memakai ikon
  marker berbeda.

Marker saat ini membuka popup ringkas dan tautan ke halaman detail tempat.
