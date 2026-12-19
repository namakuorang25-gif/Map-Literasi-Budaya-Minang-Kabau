<script>
	import { goto } from '$app/navigation';
	import { resolve } from '$app/paths';
	import { onMount } from 'svelte';
	import 'maplibre-gl/dist/maplibre-gl.css';
	import mapWorkerUrl from 'maplibre-gl/dist/maplibre-gl-worker.mjs?url';

	let { regions = [], selectedRegion = null, places = [] } = $props();
	let mapElement;
	let mapInstance;
	let loadError = $state('');
	let isLoading = $state(true);
	let zoomPercent = $state(100);
	let zoomReady = $state(false);
	let baseZoom = 6;

	const MIN_ZOOM_PERCENT = 50;
	const MAX_ZOOM_PERCENT = 300;
	const ZOOM_STEP_PERCENT = 25;

	const REGION_COLORS = {
		agam: '#d8a85f',
		dharmasraya: '#7fa68b',
		'kepulauan-mentawai': '#6ba8a1',
		'lima-puluh-kota': '#d67d58',
		'padang-pariaman': '#8d9cbd',
		pasaman: '#c47b81',
		'pasaman-barat': '#79a7c7',
		'pesisir-selatan': '#719b83',
		sijunjung: '#b892c3',
		solok: '#dfb95d',
		'solok-selatan': '#6fa6a2',
		'tanah-datar': '#d08b67',
		padang: '#8a9fc4',
		bukittinggi: '#c97d88',
		'padang-panjang': '#8eaa6b',
		pariaman: '#65a4b8',
		payakumbuh: '#b99567',
		sawahlunto: '#9a8bc1',
		'kota-solok': '#c5a75f'
	};

	const regionColorExpression = [
		'match',
		['get', 'regionSlug'],
		...Object.entries(REGION_COLORS).flat(),
		'#c88932'
	];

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

		const geojson = await response.json();
		const features = Array.isArray(geojson.features) ? geojson.features : [];

		return features.map((feature) => ({
			...feature,
			properties: {
				...(feature.properties ?? {}),
				regionSlug: region.slug,
				regionName: region.name
			}
		}));
	}

	function extendBounds(coordinates, bounds) {
		if (!Array.isArray(coordinates)) return;
		if (
			typeof coordinates[0] === 'number' &&
			typeof coordinates[1] === 'number' &&
			Number.isFinite(coordinates[0]) &&
			Number.isFinite(coordinates[1])
		) {
			bounds.extend(coordinates);
			return;
		}

		for (const coordinate of coordinates) extendBounds(coordinate, bounds);
	}

	function createPopupContent(place) {
		const container = document.createElement('div');
		const title = document.createElement('strong');
		title.textContent = place.name;
		container.append(title);

		const description = document.createElement('p');
		description.className = 'map-place-description';
		description.textContent = place.summary ?? place.description ?? '';
		container.append(description);

		const detailsLink = document.createElement('a');
		detailsLink.href = resolve('/peta/[daerah]/[tempat]', {
			daerah: place.regionSlug,
			tempat: place.slug
		});
		detailsLink.textContent = 'Lihat informasi tempat';
		container.append(detailsLink);

		if (place.coordinateSource) {
			const source = document.createElement('p');
			source.className = 'map-place-source';
			const link = document.createElement('a');
			link.href = place.coordinateSource;
			link.target = '_blank';
			link.rel = 'noreferrer';
			link.textContent = 'Sumber koordinat: OpenStreetMap';
			source.append(link);
			container.append(source);
		}

		return container;
	}

	const MARKER_STYLES = {
		hospital: { color: '#dc2626', icon: 'cross' },
		'rumah-sakit': { color: '#dc2626', icon: 'cross' },
		school: { color: '#2563eb', icon: 'school' },
		sekolah: { color: '#2563eb', icon: 'school' },
		masjid: { color: '#059669', icon: 'mosque' },
		wisata: { color: '#059669', icon: 'camera' },
		budaya: { color: '#7c3aed', icon: 'museum' },
		kuliner: { color: '#ea580c', icon: 'fork' },
		sejarah: { color: '#b91c1c', icon: 'museum' },
		arsitektur: { color: '#2563eb', icon: 'museum' },
		tradisi: { color: '#0d9488', icon: 'spark' }
	};

	function getMarkerStyle(place) {
		const markerKey = (
			place.markerType ??
			place.categorySlug ??
			place.categoryName ??
			''
		)
			.toString()
			.toLowerCase()
			.trim();

		return MARKER_STYLES[markerKey] ?? MARKER_STYLES.wisata;
	}

	function createMarkerSvg(style) {
		const icons = {
			cross: '<path d="M22 10h7v7h7v7h-7v7h-7v-7h-7v-7h7z" fill="currentColor"/>',
			school:
				'<path d="M29 11 10 21l19 10 19-10zM14 26v7c4 3 26 3 30 0v-7l-15 8z" fill="currentColor"/>',
			mosque:
				'<path d="M29 13c-8 4-10 10-10 16h20c0-6-2-12-10-16zM29 31c-7 0-13 4-13 8h26c0-4-6-8-13-8z" fill="currentColor"/>',
			camera:
				'<path d="M20 16h8l3 4h8v18H19V20h4zm5 7a7 7 0 1 0 0 14 7 7 0 0 0 0-14zm0 4a3 3 0 1 1 0 6 3 3 0 0 1 0-6z" fill="currentColor"/>',
			museum:
				'<path d="M29 9 12 17v4h34v-4zm-13 14h5v12h-5zm9 0h5v12h-5zm9 0h5v12h-5zM10 37h38v5H10z" fill="currentColor"/>',
			fork:
				'<path d="M20 10v12m5-12v12m5-12v12m-10 2h10v24h-5V24h-5zm15-2v27h5V26c7-2 7-13 0-16z" fill="currentColor"/>',
			spark:
				'<path d="m29 9 4 12 12 4-12 4-4 12-4-12-12-4 12-4z" fill="currentColor"/>'
		};

		const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg');
		svg.setAttribute('viewBox', '0 0 58 62');
		svg.setAttribute('aria-hidden', 'true');
		svg.setAttribute('class', 'map-place-marker-svg');
		svg.innerHTML = `
			<path d="M29 2C14.6 2 3 13.2 3 27.1 3 44.7 29 60 29 60s26-15.3 26-32.9C55 13.2 43.4 2 29 2z" fill="${style.color}" stroke="#fff" stroke-width="3"/>
			<circle cx="29" cy="27" r="16" fill="#fff"/>
		`;

		const iconContainer = document.createElementNS(
			'http://www.w3.org/2000/svg',
			'g'
		);
		iconContainer.setAttribute('transform', 'translate(0 10)');
		iconContainer.setAttribute('color', style.color);
		iconContainer.innerHTML = icons[style.icon] ?? icons.spark;
		svg.append(iconContainer);
		return svg;
	}

	function updateZoomPercent() {
		if (!mapInstance || !zoomReady) return;

		const percent = 100 * 2 ** (mapInstance.getZoom() - baseZoom);
		zoomPercent = Math.max(
			MIN_ZOOM_PERCENT,
			Math.min(MAX_ZOOM_PERCENT, Math.round(percent))
		);
	}

	function changeZoom(delta) {
		if (!mapInstance || !zoomReady) return;

		const nextPercent = Math.max(
			MIN_ZOOM_PERCENT,
			Math.min(MAX_ZOOM_PERCENT, zoomPercent + delta)
		);
		zoomPercent = nextPercent;
		mapInstance.jumpTo({ zoom: baseZoom + Math.log2(nextPercent / 100) });
	}

	function addPlaceMarkers(map, maplibre, mapPlaces) {
		for (const place of mapPlaces) {
			const latitude = Number(place.latitude);
			const longitude = Number(place.longitude);
			if (!Number.isFinite(latitude) || !Number.isFinite(longitude)) continue;

			const markerElement = document.createElement('div');
			markerElement.className = 'map-place-marker-anchor';

			const button = document.createElement('button');
			button.type = 'button';
			button.className = 'map-place-marker';
			button.setAttribute('aria-label', `Informasi tentang ${place.name}`);
			button.title = place.name;
			button.append(createMarkerSvg(getMarkerStyle(place)));
			markerElement.append(button);

			const popup = new maplibre.Popup({
				offset: 28,
				closeButton: true
			}).setDOMContent(createPopupContent(place));

			new maplibre.Marker({ element: markerElement, anchor: 'bottom' })
				.setLngLat([longitude, latitude])
				.setPopup(popup)
				.addTo(map);
		}
	}

	onMount(() => {
		let map;
		let disposed = false;

		async function initializeMap() {
			try {
				const maplibre = await import('maplibre-gl');
				if (disposed || !mapElement) return;
				maplibre.setWorkerUrl(mapWorkerUrl);

				map = new maplibre.Map({
					container: mapElement,
					style: {
						version: 8,
						sources: {},
						layers: [
							{
								id: 'background',
								type: 'background',
								paint: {
									'background-color': '#f5f5f4',
									'background-opacity': 0
								}
							}
						]
					},
					center: [100.3, -0.5],
					zoom: 6,
					pitch: 20,
					bearing: -8,
					maxPitch: 35,
					dragPan: true,
					dragRotate: false,
					pitchWithRotate: false,
					scrollZoom: false,
					attributionControl: false
				});

				map.on('error', (event) => {
					if (disposed) return;
					console.error('Peta interaktif gagal dimuat.', event.error);
					if (!map.isStyleLoaded()) {
						loadError =
							'Peta tidak dapat dimuat. Muat ulang halaman untuk mencoba lagi.';
						isLoading = false;
					}
				});

				map.on('load', () => {
					if (disposed) return;
					void (async () => {
						try {
							const regionsToDisplay = selectedRegion
								? [selectedRegion]
								: regions;
							const featureGroups = await Promise.all(
								regionsToDisplay.map((region) => loadRegionGeoJson(region))
							);
							if (disposed) return;

							const features = featureGroups.flat();
							if (features.length === 0) {
								throw new Error('Batas daerah tidak memiliki geometri.');
							}

							map.addSource('regions', {
								type: 'geojson',
								data: { type: 'FeatureCollection', features }
							});
							map.addLayer({
								id: 'region-fill',
								type: 'fill',
								source: 'regions',
								paint: {
									'fill-color': regionColorExpression,
									'fill-opacity': selectedRegion ? 0.65 : 0.72
								}
							});

							map.addLayer({
								id: 'region-outline',
								type: 'line',
								source: 'regions',
								paint: {
									'line-color': selectedRegion ? '#a16207' : '#705a3a',
									'line-width': selectedRegion ? 2 : 1.4,
									'line-opacity': 0.9
								}
							});

							if (!selectedRegion) {
								map.on('click', 'region-fill', (event) => {
									const slug = event.features?.[0]?.properties?.regionSlug;
									if (slug) void goto(resolve('/peta/[daerah]', { daerah: slug }));
								});
								map.on('mouseenter', 'region-fill', () => {
									map.getCanvas().style.cursor = 'pointer';
								});
								map.on('mouseleave', 'region-fill', () => {
									map.getCanvas().style.cursor = '';
								});
							}

							const bounds = new maplibre.LngLatBounds();
							for (const feature of features) {
								extendBounds(feature.geometry?.coordinates, bounds);
							}
							if (bounds.isEmpty()) {
								throw new Error(
									'Batas daerah tidak memiliki koordinat yang valid.'
								);
							}

							map.fitBounds(bounds, {
								padding: selectedRegion ? 42 : 20,
								maxZoom: selectedRegion ? 13 : 7,
								pitch: 20,
								bearing: -8,
								duration: 0
							});

							map.jumpTo({ zoom: map.getZoom() + 1 });
							baseZoom = map.getZoom();
							map.setMinZoom(
								Math.max(0, baseZoom + Math.log2(MIN_ZOOM_PERCENT / 100))
							);
							map.setMaxZoom(baseZoom + Math.log2(MAX_ZOOM_PERCENT / 100));
							zoomPercent = 100;
							zoomReady = true;
							mapInstance = map;
							map.on('zoomend', updateZoomPercent);

							if (selectedRegion) addPlaceMarkers(map, maplibre, places);
						} catch (error) {
							if (disposed) return;
							console.error('Batas wilayah gagal ditampilkan.', error);
							loadError =
								'Batas peta daerah belum dapat dimuat. Muat ulang halaman untuk mencoba lagi.';
						} finally {
							if (!disposed) isLoading = false;
						}
					})();
				});
			} catch (error) {
				if (disposed) return;
				console.error('Peta interaktif gagal diinisialisasi.', error);
				loadError =
					'Peta tidak dapat dibuka. Muat ulang halaman untuk mencoba lagi.';
				isLoading = false;
			}
		}

		void initializeMap();

		return () => {
			disposed = true;
			map?.remove();
			mapInstance = undefined;
			zoomReady = false;
		};
	});
</script>

<div
	bind:this={mapElement}
	class={`peta-map-canvas relative min-w-0 overflow-hidden rounded-xl bg-transparent ${
		selectedRegion
			? 'h-[24rem] sm:h-[30rem] lg:h-[34rem]'
			: 'h-[32rem] sm:h-[36rem] lg:h-[calc(100vh-8rem)] lg:max-h-[52rem]'
	}`}
	role="region"
	aria-label={selectedRegion
		? `Peta ${selectedRegion.name}`
		: 'Peta interaktif Sumatera Barat'}
>
	<div
		class="absolute top-4 left-4 z-10 inline-flex items-center rounded-lg border border-stone-200 bg-white/95 p-1 shadow-md backdrop-blur-sm"
		role="group"
		aria-label="Kontrol skala peta"
	>
		<button
			type="button"
			class="grid h-8 w-8 place-items-center rounded-md text-lg font-semibold text-stone-700 transition hover:bg-amber-50 hover:text-amber-900 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-amber-800 disabled:cursor-not-allowed disabled:opacity-40"
			aria-label="Perkecil peta"
			onclick={() => changeZoom(-ZOOM_STEP_PERCENT)}
			disabled={!zoomReady || zoomPercent <= MIN_ZOOM_PERCENT}
		>
			−
		</button>
		<output
			class="min-w-14 px-1 text-center text-sm font-semibold tabular-nums text-stone-800"
			aria-live="polite"
			aria-label="Skala peta"
		>
			{zoomPercent}%
		</output>
		<button
			type="button"
			class="grid h-8 w-8 place-items-center rounded-md text-lg font-semibold text-stone-700 transition hover:bg-amber-50 hover:text-amber-900 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-amber-800 disabled:cursor-not-allowed disabled:opacity-40"
			aria-label="Perbesar peta"
			onclick={() => changeZoom(ZOOM_STEP_PERCENT)}
			disabled={!zoomReady || zoomPercent >= MAX_ZOOM_PERCENT}
		>
			+
		</button>
	</div>

	{#if isLoading}
		<p
			class="pointer-events-none absolute top-4 left-1/2 z-10 -translate-x-1/2 rounded-md bg-white/90 px-3 py-2 text-sm text-stone-600 shadow-sm"
			role="status"
		>
			Memuat peta daerah…
		</p>
	{/if}

	{#if loadError}
		<p
			class="absolute top-4 right-4 left-4 z-10 rounded-md bg-white px-3 py-2 text-sm text-red-800 shadow-sm"
			role="alert"
		>
			{loadError}
		</p>
	{/if}
</div>

<style>
	:global(.peta-map-page .peta-map-canvas) {
		height: 100%;
		max-height: none;
	}

	:global(.map-place-marker-anchor) {
		display: grid;
		width: 64px;
		height: 68px;
		place-items: center;
	}

	:global(.map-place-marker) {
		display: grid;
		width: 60px;
		height: 64px;
		padding: 0;
		place-items: center;
		border: 0;
		background: transparent;
		filter: drop-shadow(0 3px 4px rgb(41 37 36 / 40%));
		cursor: pointer;
		transition: transform 150ms ease-out;
	}

	:global(.map-place-marker:hover) {
		transform: translateY(-2px) scale(1.05);
	}

	:global(.map-place-marker:active) {
		transform: scale(0.96);
	}

	:global(.map-place-marker:focus-visible) {
		border-radius: 8px;
		outline: 3px solid #1c1917;
		outline-offset: 3px;
	}

	:global(.map-place-marker img) {
		display: block;
		width: 100%;
		height: 100%;
		object-fit: contain;
		pointer-events: none;
	}

	:global(.map-place-description) {
		margin: 0.35rem 0;
		font-size: 0.85rem;
		line-height: 1.4;
	}

	:global(.map-place-source) {
		margin: 0.4rem 0 0;
		font-size: 0.75rem;
	}
</style>
