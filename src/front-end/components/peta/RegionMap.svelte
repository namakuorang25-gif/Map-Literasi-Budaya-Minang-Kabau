<script>
	import { goto } from '$app/navigation';
	import { onMount } from 'svelte';
	import 'leaflet/dist/leaflet.css';

	let { regions = [], selectedRegion = null } = $props();
	let mapElement;
	let loadError = $state('');
	let tilesUnavailable = $state(false);
	let isLoading = $state(true);

	const geojsonUrls = import.meta.glob('../../assets/map/*.geojson', {
		eager: true,
		import: 'default',
		query: '?url'
	});

	function slugFromPath(path) {
		return path
			.split('/')
			.at(-1)
			?.replace(/\.geojson$/i, '')
			.toLowerCase()
			.replace(/[^a-z0-9]+/g, '-')
			.replace(/^-|-$/g, '');
	}

	async function loadRegionGeoJson(region) {
		const assetEntry = Object.entries(geojsonUrls).find(
			([filePath]) => slugFromPath(filePath) === region.slug
		);
		if (!assetEntry)
			throw new Error(`Batas wilayah ${region.name} tidak ditemukan.`);

		const response = await fetch(assetEntry[1]);
		if (!response.ok)
			throw new Error(`Gagal memuat batas wilayah ${region.name}.`);

		return response.json();
	}

	onMount(() => {
		let map;
		let disposed = false;

		async function initializeMap() {
			try {
				const leaflet = (await import('leaflet')).default;
				if (disposed || !mapElement) return;

				map = leaflet.map(mapElement, {
					zoomControl: true,
					scrollWheelZoom: false,
					preferCanvas: true
				});

				const tileLayer = leaflet
					.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
						attribution:
							'&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors',
						maxZoom: 19,
						className: 'map-tiles'
					})
					.addTo(map);

				tileLayer.on('tileerror', () => {
					tilesUnavailable = true;
				});

				const regionsToDisplay = selectedRegion ? [selectedRegion] : regions;
				const regionData = await Promise.all(
					regionsToDisplay.map(async (region) => ({
						region,
						geojson: await loadRegionGeoJson(region)
					}))
				);

				if (disposed) return;

				const boundaries = regionData.map(({ region, geojson }) => {
					let boundary;
					boundary = leaflet.geoJSON(geojson, {
						style: {
							color: selectedRegion ? '#b45309' : '#78716c',
							weight: selectedRegion ? 2 : 1.5,
							opacity: 0.9,
							fillColor: '#f59e0b',
							fillOpacity: selectedRegion ? 0.2 : 0.12
						},
						onEachFeature(_feature, featureLayer) {
							featureLayer.bindTooltip(region.name, { sticky: true });
							featureLayer.on('mouseover', () => {
								featureLayer.setStyle({ fillOpacity: 0.35, weight: 2 });
							});
							featureLayer.on('mouseout', () =>
								boundary.resetStyle(featureLayer)
							);
							featureLayer.on('click', () => {
								void goto(`/peta/${region.slug}`);
							});
						}
					});
					return boundary.addTo(map);
				});

				const bounds = leaflet.featureGroup(boundaries).getBounds();
				if (!bounds.isValid())
					throw new Error('Batas daerah tidak memiliki koordinat yang valid.');

				map.fitBounds(bounds, {
					padding: [24, 24],
					maxZoom: selectedRegion ? 12 : 8
				});
			} catch (error) {
				console.error('Peta daerah gagal dimuat.', error);
				loadError =
					'Batas peta daerah belum dapat dimuat. Muat ulang halaman untuk mencoba lagi.';
			} finally {
				isLoading = false;
			}
		}

		void initializeMap();

		return () => {
			disposed = true;
			map?.remove();
		};
	});
</script>

<div
	bind:this={mapElement}
	class={`relative min-w-0 overflow-hidden rounded-xl border border-stone-200 bg-stone-100 ${
		selectedRegion
			? 'h-[24rem] sm:h-[30rem] lg:h-[34rem]'
			: 'h-[32rem] sm:h-[36rem] lg:h-[calc(100vh-8rem)] lg:max-h-[52rem]'
	}`}
	role="region"
	aria-label={selectedRegion
		? `Peta ${selectedRegion.name}`
		: 'Peta interaktif Sumatera Barat'}
>
	{#if isLoading}
		<p
			class="pointer-events-none absolute top-4 left-1/2 z-[1000] -translate-x-1/2 rounded-md bg-white/90 px-3 py-2 text-sm text-stone-600 shadow-sm"
			role="status"
		>
			Memuat batas daerah…
		</p>
	{/if}

	{#if loadError}
		<p
			class="absolute top-4 right-4 left-4 z-[1000] rounded-md bg-white px-3 py-2 text-sm text-red-800 shadow-sm"
			role="alert"
		>
			{loadError}
		</p>
	{/if}

	{#if tilesUnavailable}
		<p
			class="absolute bottom-8 left-2 z-[1000] rounded bg-white/90 px-2 py-1 text-xs text-stone-600 shadow-sm"
			role="status"
		>
			Peta dasar tidak tersedia. Periksa koneksi internet.
		</p>
	{/if}
</div>

<style>
	:global(.map-tiles) {
		filter: grayscale(1) brightness(1.1) contrast(0.75);
		opacity: 0.8;
	}
</style>
