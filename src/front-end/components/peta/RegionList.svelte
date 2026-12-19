<script>
	import { resolve } from '$app/paths';
	let { regions = [] } = $props();

	// Mengambil gambar logo wilayah dari folder logo utama.
	const logoModules = import.meta.glob('#lib/assets/logo/Logo*', {
		eager: true,
		query: '?url',
		import: 'default'
	});

	// Pemetaan slug daerah ke nama file logo di assets/logo.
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

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> bef749b (Merapikan keseluruhan dan menghilangkan mvp tidak diperlukan (gagal))
<ul class="grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
=======
<ul
	aria-label="Pilih kabupaten atau kota"
	class="flex h-full min-h-0 flex-col gap-3 overflow-y-auto overscroll-contain pr-2"
>
>>>>>>> 7492f17 (setengah jalan front end)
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
<<<<<<< HEAD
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
					<p class="break-words text-sm font-semibold leading-snug text-stone-900 group-hover:text-amber-900">
						{region.name}
					</p>
					<p class="break-words text-xs text-stone-500">{region.capital}</p>
				</div>
			</a>
		</li>
	{/each}
</ul>
=======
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
>>>>>>> b911b14 (Mempebarui map part 2.5)
=======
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
>>>>>>> bef749b (Merapikan keseluruhan dan menghilangkan mvp tidak diperlukan (gagal))
