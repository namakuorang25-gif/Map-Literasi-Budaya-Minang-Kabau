<script>
	import { resolve } from '$app/paths';
	let { regions = [] } = $props();

	// Mengambil semua gambar logo dari folder assets/logo/
	// Jika folder assets ada di luar src/lib, sesuaikan path-nya (misal: '../../../assets/logo/*')
	const logoModules = import.meta.glob('#lib/assets/logo/*', {
		eager: true,
		query: '?url',
		import: 'default'
	});

	// Pemetaan slug daerah ke nama file logo asli di folder assets/logo/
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

<div class="flex h-full min-h-0 flex-col overflow-hidden rounded-xl border border-stone-200 bg-white">
	<header class="flex items-center justify-between border-b border-stone-200 px-4 py-3">
		<div>
			<h2 class="font-semibold text-stone-900">Daerah</h2>
			<p class="text-xs text-stone-500">Kabupaten dan kota</p>
		</div>
		<span
			class="rounded-full bg-amber-50 px-2.5 py-1 text-xs font-semibold tabular-nums text-amber-900"
			aria-label={`${regions.length} daerah`}
		>
			{regions.length}
		</span>
	</header>

	<nav class="min-h-0 flex-1 overflow-y-auto p-2" aria-label="Pilih daerah">
		<ul class="space-y-1">
			{#each regions as region (region.slug)}
				<li>
					<a
						href={`/peta/${region.slug}`}
						class="group flex min-h-12 items-center justify-between gap-3 rounded-lg px-3 py-2 transition-colors hover:bg-amber-50 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-amber-700"
					>
						<span class="min-w-0">
							<span class="block truncate text-sm font-medium text-stone-800">{region.name}</span>
							<span class="block truncate text-xs text-stone-500">{region.capital}</span>
						</span>
						<svg
							aria-hidden="true"
							viewBox="0 0 16 16"
							fill="none"
							class="h-4 w-4 shrink-0 text-stone-400 transition-transform group-hover:translate-x-0.5 group-hover:text-amber-800"
						>
							<path d="M3 8h9m-4-4 4 4-4 4" stroke="currentColor" stroke-width="1.5" />
						</svg>
					</a>
				</li>
			{/each}
		</ul>
	</nav>
</div>
