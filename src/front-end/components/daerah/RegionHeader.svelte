<script>
	import { resolve } from '$app/paths';
	let { region } = $props();
</script>

<header class="overflow-hidden rounded-2xl border border-[#d49a37]/40 bg-[#fcf9f2] shadow-md">
	<div class="px-6 py-5">
		<a
			href={resolve('/peta')}
			class="inline-flex items-center gap-1.5 text-sm font-semibold text-amber-800 transition-colors hover:text-[#67140f] hover:underline"
		>
			&larr; Semua Daerah
		</a>

		<h1 class="mt-1.5 text-2xl font-extrabold tracking-tight text-[#3d0c08] sm:text-3xl">
			{region.name}
		</h1>
	</div>
</header>
