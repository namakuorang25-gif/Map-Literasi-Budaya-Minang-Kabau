<script>
	import { resolve } from '$app/paths';
	let { regions = [] } = $props();

	// Ambil semua file logo dari folder assets/logo/
	const logoModules = import.meta.glob('#lib/assets/logo/*', {
		eager: true,
		query: '?url',
		import: 'default'
	});

	// Cocokkan slug daerah dengan nama file logo aslinya
	const fileBySlug = {
		'agam': 'LogoKabupatenAgam.png',
		'dharmasraya': 'LogoKabupatenDharmasraya.png',
		'kepulauan-mentawai': 'LogoKabupatenKepulauanMentawai.jpg',
		'lima-puluh-kota': 'LogoKabupaten50Kota.png',
		'padang-pariaman': 'LogoKabupatenPadangPariaman.png',
		'pasaman': 'LogoKabupatenPasaman.png',
		'pasaman-barat': 'LogoKabupatenPasamanBarat.jpg',
		'pesisir-selatan': 'LogoKabupatenPesisirSelatan.png',
		'sijunjung': 'LogoKabupatenSijunjung.webp',
		'solok': 'LogoKabupatenSolok.png',
		'solok-selatan': 'LogoKabupatenSolokSelatan.jpg',
		'tanah-datar': 'LogoKabupatenTanahDatar.png',
		'bukittinggi': 'LogoKotaBukitTinggi.png',
		'padang': 'LogoKotaPadang.png',
		'padang-panjang': 'LogoKotaPadangPanjang.png',
		'pariaman': 'LogoKotaPariaman.png',
		'payakumbuh': 'LogoKotaPayakumbuh.jpg',
		'sawahlunto': 'LogoKotaSawahlunto.png',
		'kota-solok': 'LogoKotaSolok.png'
	};

	function getLogo(slug) {
		const filename = fileBySlug[slug];
		if (!filename) return null;
		const match = Object.entries(logoModules).find(([path]) =>
			path.endsWith('/' + filename)
		);
		return match ? match[1] : null;
	}
</script>

<ul
	class="region-list relative flex h-full flex-col overflow-y-auto overscroll-contain rounded-xl border border-amber-200/80 bg-white"
>
	<span
		class="pointer-events-none absolute inset-y-0 left-0 z-10 w-[5px] rounded-l-xl bg-gradient-to-b from-[#7f1d1d] via-[#f5cf55] to-[#171717]"
		aria-hidden="true"
	></span>
	{#each regions as region (region.slug)}
		{@const logoUrl = getLogo(region.slug)}
		<li class="shrink-0 border-b border-amber-100 last:border-b-0">
			<a
				href={resolve(`/peta/${region.slug}`)}
				class="group flex items-center gap-3 bg-white px-3.5 py-2.5 transition-colors duration-200 hover:bg-amber-50/60 focus-visible:z-10 focus-visible:outline-2 focus-visible:outline-inset focus-visible:outline-amber-800"
			>
				{#if logoUrl}
					<div class="flex h-10 w-10 shrink-0 items-center justify-center rounded-lg bg-amber-50/60 p-1">
						<img
							src={logoUrl}
							alt="Logo {region.name}"
							class="h-full w-full object-contain"
						/>
					</div>
				{/if}

				<p class="min-w-0 flex-1 truncate text-sm font-semibold text-stone-900 group-hover:text-amber-900">
					{region.name}
				</p>
				<div class="min-w-0 max-w-[42%] text-right">
					<p class="text-[0.65rem] font-semibold uppercase tracking-wide text-stone-500">
						Kota
					</p>
					<p class="truncate text-xs text-stone-700">
						{region.capital}
					</p>
				</div>
			</a>
		</li>
	{/each}
</ul>

<style>
	.region-list {
		scrollbar-width: none;
	}

	.region-list::-webkit-scrollbar {
		display: none;
	}
</style>

