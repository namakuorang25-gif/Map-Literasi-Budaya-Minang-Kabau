<script>
	import { resolve } from '$app/paths';
	import RegionHeader from '#lib/components/daerah/RegionHeader.svelte';
	import CategoryFilter from '#lib/components/daerah/CategoryFilter.svelte';
	import PlaceCard from '#lib/components/daerah/PlaceCard.svelte';
	import RegionPinMap from '#lib/components/peta/RegionPinMap.svelte';
	import RegionChat from '#lib/components/ai/RegionChat.svelte';

	let { data } = $props();
	let selectedPlace = $state(null);
	let selectedCategory = $state(null);
	let initializedRegion;
	let filteredPlaces = $derived(
		selectedCategory
			? data.places.filter((place) => place.categorySlug === selectedCategory)
			: data.places
	);

	$effect(() => {
		if (initializedRegion !== data.region.slug) {
			initializedRegion = data.region.slug;
			selectedCategory = data.activeCategory ?? null;
			selectedPlace = null;
		}
	});

	function selectCategory(category) {
		selectedCategory = category;
		selectedPlace = null;
	}
</script>

<div class="space-y-6">
	<RegionHeader region={data.region} />
	<div
		class={selectedPlace
			? 'grid gap-4 lg:grid-cols-[minmax(0,1fr)_18rem]'
			: 'grid grid-cols-1 gap-4'}
	>
		{#key data.region.slug}
			<RegionPinMap
				region={data.region}
				places={filteredPlaces}
				passwordRequired={data.pinEditorPasswordRequired}
				onPlaceSelect={(place) => (selectedPlace = place)}
			/>
		{/key}
		{#if selectedPlace}
			<aside class="overflow-hidden rounded-xl border border-stone-200 bg-white shadow-sm">
				<div class="flex items-start justify-between gap-3 border-b border-stone-100 p-4">
					<div>
						<p class="text-xs font-semibold uppercase tracking-wide text-amber-800">
							{selectedPlace.categoryName}
						</p>
						<h2 class="mt-1 text-lg leading-snug font-semibold text-stone-900">
							{selectedPlace.name}
						</h2>
					</div>
					<button
						type="button"
						class="grid h-8 w-8 shrink-0 place-items-center rounded-full text-xl text-stone-500 hover:bg-stone-100 hover:text-stone-900"
						aria-label="Tutup detail tempat"
						onclick={() => (selectedPlace = null)}
					>
						×
					</button>
				</div>
				{#if selectedPlace.photoUrl}
					<img
						src={selectedPlace.photoUrl}
						alt="Foto {selectedPlace.name}"
						class="h-36 w-full object-cover"
					/>
				{:else}
					<div
						class="grid h-28 place-items-center bg-gradient-to-br from-amber-100 to-rose-100 px-4 text-center text-sm text-stone-600"
					>
						Foto tempat belum tersedia
					</div>
				{/if}
				<div class="space-y-4 p-4">
					<p class="text-sm leading-6 text-stone-700">
						{selectedPlace.summary ?? selectedPlace.description}
					</p>
					{#if selectedPlace.address}
						<p class="border-t border-stone-100 pt-3 text-sm text-stone-600">
							{selectedPlace.address}
						</p>
					{/if}
					<div class="flex flex-col gap-2">
						{#if selectedPlace.editorManaged}
							<a
								href={resolve('/peta/[daerah]', {
									daerah: selectedPlace.regionSlug
								})}
								class="rounded-lg bg-amber-800 px-4 py-2.5 text-center text-sm font-semibold text-white hover:bg-amber-900"
							>
								Lihat peta {data.region.name}
							</a>
						{:else}
							<a
								href={resolve('/peta/[daerah]/[tempat]', {
									daerah: selectedPlace.regionSlug,
									tempat: selectedPlace.slug
								})}
								class="rounded-lg bg-amber-800 px-4 py-2.5 text-center text-sm font-semibold text-white hover:bg-amber-900"
							>
								Lihat detail tempat
							</a>
						{/if}
						{#if selectedPlace.coordinateSource}
							<a
								href={selectedPlace.coordinateSource}
								target="_blank"
								rel="noreferrer"
								class="rounded-lg border border-stone-200 px-4 py-2.5 text-center text-sm font-medium text-stone-700 hover:bg-stone-50"
							>
								Lihat sumber lokasi:
								{selectedPlace.coordinateSourceLabel ?? 'OpenStreetMap'}
							</a>
						{/if}
					</div>
				</div>
			</aside>
		{/if}
	</div>
	<div class="grid min-w-0 gap-6 lg:grid-cols-2 lg:items-start">
		<section class="min-w-0 space-y-4" aria-label="Informasi daerah">
			<h2 class="text-xl font-bold text-[#3d0c08]">Informasi daerah</h2>
			<CategoryFilter active={selectedCategory} onSelect={selectCategory} />
			{#if filteredPlaces.length > 0}
				<div class="grid gap-4 sm:grid-cols-2">
					{#each filteredPlaces as place (place.slug)}
						<PlaceCard {place} regionSlug={data.region.slug} />
					{/each}
				</div>
			{:else}
				<p class="rounded-xl border border-stone-200 bg-white p-4 text-sm text-stone-600">
					Belum ada informasi untuk kategori ini. Pilih kategori lain atau tampilkan semua.
				</p>
			{/if}
		</section>
		<RegionChat region={data.region} />
	</div>
	<div>
		<a
			href={resolve('/peta')}
			class="inline-flex min-h-10 items-center rounded-lg border border-[#d49a37]/60 bg-white px-4 py-2 text-sm font-semibold text-[#67140f] transition-colors hover:border-[#67140f] hover:bg-stone-50 active:bg-white focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-amber-800"
		>
			Kembali
		</a>
	</div>
</div>
