<script>
	import { resolve } from '$app/paths';
	import RegionHeader from '#lib/components/daerah/RegionHeader.svelte';
	import SummaryCard from '#lib/components/daerah/SummaryCard.svelte';
	import CategoryFilter from '#lib/components/daerah/CategoryFilter.svelte';
	import PlaceCard from '#lib/components/daerah/PlaceCard.svelte';
	import RegionMap from '#lib/components/peta/RegionMap.svelte';

	let { data } = $props();
	let selectedPlace = $state(null);
</script>

<div class="space-y-6">
	<RegionHeader region={data.region} />
	<div class="grid gap-4 lg:grid-cols-[minmax(0,1fr)_18rem]">
		{#key data.region.slug}
			<RegionMap
				regions={[data.region]}
				selectedRegion={data.region}
				places={data.places}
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
		{:else}
			<SummaryCard region={data.region} />
		{/if}
	</div>
	<CategoryFilter active={data.activeCategory} />
	<div class="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
		{#each data.places as place (place.slug)}
			<PlaceCard {place} regionSlug={data.region.slug} />
		{/each}
	</div>
</div>
