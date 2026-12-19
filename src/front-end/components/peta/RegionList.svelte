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

<ul class="grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
	{#each regions as region (region.slug)}
		{@const logoUrl = getLogo(region.slug)}
		<li>
			<a
				href={resolve(`/peta/${region.slug}`)}
				class="group flex items-center gap-3.5 rounded-xl border border-amber-200/80 border-l-4 border-l-[#9B2C16] bg-white p-4 shadow-sm transition-all duration-200 hover:-translate-y-0.5 hover:bg-amber-50/60 hover:shadow-md"
			>
				<!-- Logo Daerah di Sebelah Kiri -->
				{#if logoUrl}
					<div
						class="flex h-12 w-12 shrink-0 items-center justify-center rounded-lg bg-amber-50/60 p-1"
					>
						<img
							src={logoUrl}
							alt="Logo {region.name}"
							class="h-full w-full object-contain"
						/>
					</div>
				{/if}

				<!-- Teks Nama Kabupaten & Ibu Kota di Sebelah Kanan -->
				<div class="min-w-0">
					<p class="truncate font-semibold text-stone-900 group-hover:text-amber-900">
						{region.name}
					</p>
					<p class="truncate text-xs text-stone-500">{region.capital}</p>
				</div>
			</a>
		</li>
	{/each}
</ul>
