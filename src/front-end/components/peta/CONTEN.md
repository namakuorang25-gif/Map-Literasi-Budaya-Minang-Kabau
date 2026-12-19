# Peta Sumatera Barat

## Mengubah warna kabupaten/kota

Palet wilayah berada di `src/front-end/components/peta/RegionMap.svelte`, pada
konstanta `REGION_COLORS`. Ubah nilai warna pada slug yang sesuai; setiap slug
harus tetap unik dan sesuai dengan `slug` di
`src/database/repositories/regions.js`.

Contoh:

```js
const REGION_COLORS = {
	agam: '#d8a85f',
	dharmasraya: '#7fa68b'
};
```

Warna cadangan untuk geometri yang slug-nya tidak ditemukan berada di akhir
`regionColorExpression`.

## Bagian peta

- `RegionMap.svelte` memuat batas GeoJSON, warna, kemiringan, dan marker peta.
- `RegionList.svelte` menampilkan daftar kabupaten/kota di halaman peta.
- `src/front-end/assets/map/*.geojson` berisi batas setiap kabupaten/kota.
- Marker tempat ditampilkan pada peta detail wilayah jika entri memiliki
  koordinat. Lihat `src/front-end/assets/map/HOW.md` untuk cara menambahkannya.
