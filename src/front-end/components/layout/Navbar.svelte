<script>
	import { page } from '$app/state';

	const links = [
		{ href: '/peta', label: 'Peta' },
		{ href: '/rute', label: 'Rute' },
		{ href: '/kuis', label: 'Kuis' }
	];
</script>

<nav class="border-b border-stone-200 bg-white">
	<div class="mx-auto flex max-w-6xl items-center justify-between px-4 py-3">
		<a href="/peta" class="font-bold text-amber-800">Literasi Minang</a>
		<div class="flex gap-4">
			{#each links as link (link.href)}
				<a
					href={link.href}
					class={page.url.pathname.startsWith(link.href)
						? 'font-semibold text-amber-700'
						: 'text-stone-600 hover:text-stone-900'}
				>
					{link.label}
				</a>
			{/each}
		</div>
	</div>
</nav>
