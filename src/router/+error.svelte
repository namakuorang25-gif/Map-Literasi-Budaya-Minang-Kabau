<script>
	import { page } from '$app/state';
	import { resolve } from '$app/paths';
</script>

<section class="mx-auto max-w-xl py-16 text-center">
	<h1 class="text-3xl font-bold text-stone-900">{page.status}</h1>
	<p class="mt-2 text-stone-600">{page.error?.message ?? 'Halaman tidak ditemukan.'}</p>
	<a href={resolve('/peta')} class="mt-6 inline-block rounded-lg bg-amber-700 px-4 py-2 text-white">
		Kembali ke Peta
	</a>
</section>
