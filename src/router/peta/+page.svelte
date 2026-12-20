<script>
	import { resolve } from '$app/paths';
	import { onMount } from 'svelte';
	import { MAP_PIN_TYPES } from '../../shared/mapPinTypes.js';
	import RegionMap from '#lib/components/peta/RegionMap.svelte';
	import RegionList from '#lib/components/peta/RegionList.svelte';

	let { data } = $props();
	let pins = $state([]);
	let pinsLoaded = $state(false);
	let editorOpen = $state(false);
	let passwordInput = $state('');
	let adminToken = $state('');
	let pinDraft = $state({
		name: '',
		regionSlug: '',
		markerType: 'wisata',
		latitude: null,
		longitude: null
	});
	let selectedPin = $state(null);
	let isPlacingPin = $state(false);
	let confirmDelete = $state(false);
	let busy = $state(false);
	let pinMessage = $state('');
	let pinError = $state('');
	let pinsLoadError = $state('');

	async function requestJson(path, { method = 'GET', body, password = null } = {}) {
		const headers = {};
		if (body !== undefined) headers['Content-Type'] = 'application/json';
		if (password) headers.Authorization = `Bearer ${password}`;

		let response;
		try {
			response = await fetch(path, {
				method,
				headers,
				body: body === undefined ? undefined : JSON.stringify(body)
			});
		} catch (error) {
			throw new Error('Tidak dapat terhubung ke server pin.', { cause: error });
		}

		let payload = null;
		if (response.status !== 204) {
			try {
				payload = await response.json();
			} catch (error) {
				throw new Error('Server mengirim respons yang tidak dapat dibaca.', {
					cause: error
				});
			}
		}
		if (!response.ok) {
			throw new Error(payload?.error?.message ?? 'Permintaan pin gagal.');
		}
		return payload;
	}

	async function loadPins() {
		pinsLoadError = '';
		try {
			const result = await requestJson('/api/peta/pins');
			pins = result.pins;
			pinsLoaded = true;
		} catch (error) {
			console.error('Pin peta gagal dimuat.', error);
			pinsLoadError =
				error instanceof Error ? error.message : 'Pin tersimpan gagal dimuat.';
		}
	}

	onMount(() => {
		void loadPins();
	});

	async function loginToEditor(event) {
		event.preventDefault();
		busy = true;
		pinError = '';
		pinMessage = '';
		try {
			await requestJson('/api/peta/pins/auth', {
				method: 'POST',
				body: {
					password: data.pinEditorPasswordRequired ? passwordInput : ''
				}
			});
			adminToken = data.pinEditorPasswordRequired ? passwordInput : 'local-development';
			passwordInput = '';
			pinMessage = data.pinEditorPasswordRequired
				? 'Editor aktif. Pin buatan Anda dapat digeser langsung di peta.'
				: 'Editor lokal aktif. Akses ini hanya diizinkan dari komputer lokal.';
		} catch (error) {
			pinError = error instanceof Error ? error.message : 'Tidak dapat masuk editor.';
		} finally {
			busy = false;
		}
	}

	function startPinPlacement() {
		selectedPin = null;
		confirmDelete = false;
		pinError = '';
		pinMessage = 'Klik titik pada peta untuk memilih lokasi pin.';
		pinDraft = {
			name: '',
			regionSlug: '',
			markerType: 'wisata',
			latitude: null,
			longitude: null
		};
		isPlacingPin = true;
	}

	function handleMapPointSelect(point) {
		if (!adminToken || !isPlacingPin) return;
		pinDraft = {
			...pinDraft,
			latitude: point.latitude,
			longitude: point.longitude,
			regionSlug: point.regionSlug || pinDraft.regionSlug
		};
		isPlacingPin = false;
		pinMessage = 'Lokasi dipilih. Lengkapi nama dan daerah, lalu simpan.';
	}

	async function saveNewPin(event) {
		event.preventDefault();
		busy = true;
		pinError = '';
		try {
			const result = await requestJson('/api/peta/pins', {
				method: 'POST',
				password: adminToken,
				body: pinDraft
			});
			pins = [...pins, result.pin];
			pinDraft = {
				name: '',
				regionSlug: '',
				markerType: 'wisata',
				latitude: null,
				longitude: null
			};
			pinMessage = 'Pin berhasil disimpan dan tampil untuk semua pengunjung.';
		} catch (error) {
			pinError = error instanceof Error ? error.message : 'Pin gagal disimpan.';
		} finally {
			busy = false;
		}
	}

	function handlePinSelect(pin) {
		selectedPin = { ...pin };
		confirmDelete = false;
		isPlacingPin = false;
		pinError = '';
		pinMessage = '';
	}

	async function saveSelectedPin(event) {
		event.preventDefault();
		busy = true;
		pinError = '';
		try {
			const result = await requestJson(`/api/peta/pins/${selectedPin.id}`, {
				method: 'PUT',
				password: adminToken,
				body: selectedPin
			});
			pins = pins.map((pin) =>
				pin.id === result.pin.id ? result.pin : pin
			);
			selectedPin = { ...result.pin };
			pinMessage = 'Informasi pin berhasil diperbarui.';
		} catch (error) {
			pinError = error instanceof Error ? error.message : 'Pin gagal diperbarui.';
		} finally {
			busy = false;
		}
	}

	async function movePin(pin, latitude, longitude) {
		try {
			const result = await requestJson(`/api/peta/pins/${pin.id}`, {
				method: 'PUT',
				password: adminToken,
				body: { ...pin, latitude, longitude }
			});
			pins = pins.map((item) =>
				item.id === result.pin.id ? result.pin : item
			);
			if (selectedPin?.id === result.pin.id) {
				selectedPin = {
					...selectedPin,
					latitude: result.pin.latitude,
					longitude: result.pin.longitude
				};
			}
			pinError = '';
			pinMessage = 'Lokasi pin berhasil diperbarui.';
		} catch (error) {
			pinError = error instanceof Error ? error.message : 'Lokasi pin gagal disimpan.';
			throw error;
		}
	}

	async function deleteSelectedPin() {
		if (!selectedPin) return;
		busy = true;
		pinError = '';
		try {
			await requestJson(`/api/peta/pins/${selectedPin.id}`, {
				method: 'DELETE',
				password: adminToken
			});
			pins = pins.filter((pin) => pin.id !== selectedPin.id);
			selectedPin = null;
			confirmDelete = false;
			pinMessage = 'Pin berhasil dihapus.';
		} catch (error) {
			pinError = error instanceof Error ? error.message : 'Pin gagal dihapus.';
		} finally {
			busy = false;
		}
	}

	function leaveEditor() {
		adminToken = '';
		editorOpen = false;
		selectedPin = null;
		isPlacingPin = false;
		confirmDelete = false;
		pinMessage = '';
		pinError = '';
	}

	function toggleEditorPanel() {
		editorOpen = !editorOpen;
		if (!editorOpen) {
			isPlacingPin = false;
			confirmDelete = false;
		}
	}

	function handleEditorShortcut(event) {
		const target = event.target;
		if (
			target instanceof HTMLElement &&
			(target.isContentEditable || target.matches('input, textarea, select'))
		) {
			return;
		}

		const isQuoteKey =
			event.code === 'Quote' || event.key === "'" || event.key === '"';
		if (event.ctrlKey && !event.altKey && !event.metaKey && isQuoteKey) {
			event.preventDefault();
			toggleEditorPanel();
		}
	}
</script>

<svelte:window onkeydown={handleEditorShortcut} />

<div
	class="peta-map-page grid min-h-0 min-w-0 flex-1 grid-cols-1 gap-4 lg:grid-cols-[clamp(24rem,36vw,40rem)_minmax(0,1fr)] lg:gap-6"
>
	<aside
		class="order-2 flex min-h-0 min-w-0 flex-col overflow-hidden lg:order-1"
		aria-label="Daftar kabupaten dan kota"
	>
		<div
			class="flex min-h-0 flex-1 flex-col overflow-hidden rounded-xl border border-amber-200/80 bg-white"
		>
			<a
				href={resolve('/kuis')}
				class="flex shrink-0 items-center gap-3 border-b border-amber-100 px-3 py-2.5 font-brand text-lg font-extrabold tracking-tight text-[#360703] sm:text-xl lg:gap-4 lg:px-5 lg:py-3.5 lg:text-2xl"
			>
				<img
					src="/logo/ikon-peta-minangkabau-transparent.png"
					alt=""
					class="h-10 w-10 shrink-0 object-contain lg:h-16 lg:w-16"
				/>
				<span>Literasi Minang</span>
			</a>
			<div class="min-h-0 flex-1">
				<RegionList regions={data.regions} />
			</div>
		</div>
	</aside>

	<section
		class="relative order-1 min-h-0 min-w-0 lg:order-2"
		aria-label="Peta interaktif Sumatera Barat"
	>
		<RegionMap
			regions={data.regions}
			{pins}
			editMode={Boolean(adminToken && editorOpen)}
			pinPlacementMode={Boolean(adminToken && editorOpen && isPlacingPin)}
			onMapPointSelect={handleMapPointSelect}
			onPinSelect={handlePinSelect}
			onPinMove={movePin}
		/>
		<div
			class="absolute top-3 right-3 z-20 w-[min(22rem,calc(100%-1.5rem))]"
		>
			{#if editorOpen}
				<section
					class="max-h-[calc(100%-1rem)] overflow-y-auto rounded-xl border border-stone-200 bg-white/95 p-4 shadow-lg backdrop-blur"
					aria-label="Editor pin peta"
				>
					<div class="mb-3 flex items-start justify-between gap-3">
						<div>
							<p class="text-xs font-semibold uppercase tracking-wide text-amber-800">
								Peta Sumatera Barat
							</p>
							<h2 class="mt-1 text-base font-bold text-stone-900">Kelola pin</h2>
						</div>
						<button
							type="button"
							class="rounded-md px-2 py-1 text-sm font-medium text-stone-600 hover:bg-stone-100"
							onclick={leaveEditor}
						>
							Keluar
						</button>
					</div>

					{#if pinsLoadError}
						<div class="mb-3 rounded-lg bg-red-50 p-3 text-sm text-red-900" role="alert">
							<p>Pin tersimpan belum dapat dimuat: {pinsLoadError}</p>
							<button
								type="button"
								disabled={busy}
								class="mt-2 font-semibold underline underline-offset-2 disabled:opacity-60"
								onclick={loadPins}
							>
								Coba lagi
							</button>
						</div>
					{/if}

					{#if !adminToken}
						<form class="space-y-3" onsubmit={loginToEditor}>
							{#if data.pinEditorPasswordRequired}
								<p class="text-sm leading-5 text-stone-600">
									Masuk dengan kata sandi admin untuk menambah, menggeser, atau menghapus pin.
								</p>
								<label class="block text-sm font-medium text-stone-700">
									Kata sandi admin
									<input
										bind:value={passwordInput}
										type="password"
										autocomplete="current-password"
										required
										class="mt-1 w-full rounded-lg border border-stone-300 px-3 py-2 text-sm focus:border-amber-700 focus:outline-none focus:ring-2 focus:ring-amber-700/20"
									/>
								</label>
							{:else}
								<p class="text-sm leading-5 text-stone-600">
									Editor lokal hanya dapat digunakan dari komputer ini.
								</p>
							{/if}
							<button
								type="submit"
								disabled={busy}
								class="w-full rounded-lg bg-[#360703] px-4 py-2.5 text-sm font-semibold text-white hover:bg-[#4b0d06] disabled:cursor-not-allowed disabled:opacity-60"
							>
								{busy
									? 'Memeriksa…'
									: data.pinEditorPasswordRequired
										? 'Masuk editor'
										: 'Aktifkan editor'}
							</button>
						</form>
					{:else}
						<div class="space-y-3">
							<p class="text-sm leading-5 text-stone-600">
								{pinsLoaded
									? `${pins.length} pin tersimpan untuk semua pengunjung.`
									: 'Memuat pin tersimpan…'}
							</p>
							<button
								type="button"
								disabled={busy || !pinsLoaded}
								class="w-full rounded-lg bg-[#360703] px-4 py-2.5 text-sm font-semibold text-white hover:bg-[#4b0d06] disabled:cursor-not-allowed disabled:opacity-60"
								onclick={startPinPlacement}
							>
								+ Tambah pin
							</button>
							{#if isPlacingPin}
								<p class="rounded-lg bg-amber-50 px-3 py-2 text-sm text-amber-950">
									Klik lokasi pin pada peta.
								</p>
							{/if}

							{#if pinDraft.latitude !== null}
								<form class="space-y-3 border-t border-stone-200 pt-3" onsubmit={saveNewPin}>
									<h3 class="text-sm font-semibold text-stone-900">Pin baru</h3>
									<label class="block text-sm font-medium text-stone-700">
										Nama tempat
										<input
											bind:value={pinDraft.name}
											maxlength="120"
											required
											class="mt-1 w-full rounded-lg border border-stone-300 px-3 py-2 text-sm focus:border-amber-700 focus:outline-none focus:ring-2 focus:ring-amber-700/20"
										/>
									</label>
									<label class="block text-sm font-medium text-stone-700">
										Gambar ikon pin
										<select
											bind:value={pinDraft.markerType}
											class="mt-1 w-full rounded-lg border border-stone-300 px-3 py-2 text-sm focus:border-amber-700 focus:outline-none focus:ring-2 focus:ring-amber-700/20"
										>
											{#each MAP_PIN_TYPES as type (type.value)}
												<option value={type.value}>{type.label}</option>
											{/each}
										</select>
									</label>
									<label class="block text-sm font-medium text-stone-700">
										Kabupaten/kota
										<select
											bind:value={pinDraft.regionSlug}
											required
											class="mt-1 w-full rounded-lg border border-stone-300 px-3 py-2 text-sm focus:border-amber-700 focus:outline-none focus:ring-2 focus:ring-amber-700/20"
										>
											<option value="">Pilih daerah</option>
											{#each data.regions as region (region.slug)}
												<option value={region.slug}>{region.name}</option>
											{/each}
										</select>
									</label>
									<p class="text-xs text-stone-500">
										Koordinat: {pinDraft.latitude.toFixed(5)}, {pinDraft.longitude.toFixed(5)}
									</p>
									<div class="flex gap-2">
										<button
											type="submit"
											disabled={busy}
											class="flex-1 rounded-lg bg-amber-800 px-3 py-2 text-sm font-semibold text-white hover:bg-amber-900 disabled:opacity-60"
										>
											{busy ? 'Menyimpan…' : 'Simpan pin'}
										</button>
										<button
											type="button"
											class="rounded-lg border border-stone-300 px-3 py-2 text-sm font-medium text-stone-700 hover:bg-stone-50"
											onclick={() => {
												isPlacingPin = false;
												pinDraft = {
													name: '',
													regionSlug: '',
													markerType: 'wisata',
													latitude: null,
													longitude: null
												};
											}}
										>
											Batal
										</button>
									</div>
								</form>
							{/if}

							{#if selectedPin}
								<form class="space-y-3 border-t border-stone-200 pt-3" onsubmit={saveSelectedPin}>
									<h3 class="text-sm font-semibold text-stone-900">Ubah pin</h3>
									<label class="block text-sm font-medium text-stone-700">
										Nama tempat
										<input
											bind:value={selectedPin.name}
											maxlength="120"
											required
											class="mt-1 w-full rounded-lg border border-stone-300 px-3 py-2 text-sm focus:border-amber-700 focus:outline-none focus:ring-2 focus:ring-amber-700/20"
										/>
									</label>
									<label class="block text-sm font-medium text-stone-700">
										Gambar ikon pin
										<select
											bind:value={selectedPin.markerType}
											class="mt-1 w-full rounded-lg border border-stone-300 px-3 py-2 text-sm focus:border-amber-700 focus:outline-none focus:ring-2 focus:ring-amber-700/20"
										>
											{#each MAP_PIN_TYPES as type (type.value)}
												<option value={type.value}>{type.label}</option>
											{/each}
										</select>
									</label>
									<label class="block text-sm font-medium text-stone-700">
										Kabupaten/kota
										<select
											bind:value={selectedPin.regionSlug}
											required
											class="mt-1 w-full rounded-lg border border-stone-300 px-3 py-2 text-sm focus:border-amber-700 focus:outline-none focus:ring-2 focus:ring-amber-700/20"
										>
											{#each data.regions as region (region.slug)}
												<option value={region.slug}>{region.name}</option>
											{/each}
										</select>
									</label>
									<p class="text-xs text-stone-500">
										Geser penanda di peta untuk mengubah lokasinya.
									</p>
									<button
										type="submit"
										disabled={busy}
										class="w-full rounded-lg bg-amber-800 px-3 py-2 text-sm font-semibold text-white hover:bg-amber-900 disabled:opacity-60"
									>
										Simpan perubahan
									</button>
									{#if confirmDelete}
										<div class="rounded-lg bg-red-50 p-3 text-sm text-red-900">
											<p>Hapus pin “{selectedPin.name}” secara permanen?</p>
											<div class="mt-2 flex gap-2">
												<button
													type="button"
													disabled={busy}
													class="flex-1 rounded-md bg-red-800 px-3 py-2 font-semibold text-white hover:bg-red-900 disabled:opacity-60"
													onclick={deleteSelectedPin}
												>
													Hapus pin
												</button>
												<button
													type="button"
													class="rounded-md border border-red-200 px-3 py-2 font-medium hover:bg-red-100"
													onclick={() => (confirmDelete = false)}
												>
													Batal
												</button>
											</div>
										</div>
									{:else}
										<button
											type="button"
											disabled={busy}
											class="w-full rounded-lg border border-red-200 px-3 py-2 text-sm font-semibold text-red-800 hover:bg-red-50 disabled:opacity-60"
											onclick={() => (confirmDelete = true)}
										>
											Hapus pin
										</button>
									{/if}
								</form>
							{/if}
						</div>
					{/if}

					{#if pinMessage}
						<p class="mt-3 text-sm text-stone-600" role="status">{pinMessage}</p>
					{/if}
					{#if pinError}
						<p class="mt-3 text-sm text-red-800" role="alert">{pinError}</p>
					{/if}
				</section>
			{/if}
		</div>
	</section>
</div>

<style>
	.peta-map-page {
		grid-template-rows: minmax(0, 1.2fr) minmax(0, 0.8fr);
	}

	@media (min-width: 64rem) {
		.peta-map-page {
			grid-template-rows: minmax(0, 1fr);
		}
	}
</style>
