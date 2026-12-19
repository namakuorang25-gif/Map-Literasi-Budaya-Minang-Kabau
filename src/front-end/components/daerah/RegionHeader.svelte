<script>
	import { getRegionLogo } from '#lib/utils/regionLogos.js';
	let { region } = $props();
	let logoUrl = $derived(getRegionLogo(region.slug));
</script>

<header class="overflow-hidden rounded-2xl border border-[#d49a37]/40 bg-white shadow-sm">
	<div class="flex min-w-0 items-center gap-4 px-5 py-4 sm:px-6">
		{#if logoUrl}
			<div class="grid h-14 w-14 shrink-0 place-items-center rounded-xl bg-white p-1">
				<img
					src={logoUrl}
					alt="Logo {region.name}"
					class="h-full w-full object-contain"
				/>
			</div>
		{/if}
		<h1
			class="min-w-0 [overflow-wrap:anywhere] text-2xl font-extrabold tracking-tight text-[#3d0c08] sm:text-3xl"
		>
			{region.name}
		</h1>
	</div>
</header>
