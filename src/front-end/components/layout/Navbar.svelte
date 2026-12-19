<script>
	import { page } from '$app/state';

	const links = [
		{ href: '/peta', label: 'Peta' },
		{ href: '/rute', label: 'Rute' },
		{ href: '/kuis', label: 'Kuis' }
	];
</script>

<nav class="border-b border-amber-200/70 bg-white/85 backdrop-blur-md">
	<div class="mx-auto flex max-w-6xl items-center justify-between px-4 py-3">
		<a href="/peta" class="flex items-center gap-2 font-bold text-amber-900">
			<img
				src="/rumah-gadang.jpeg"
				alt="Logo Rumah Gadang"
				class="h-7 w-7 object-contain"
			/>
			<span>Literasi Minang</span>
		</a>
		<div class="flex gap-4">
			<!-- ...kode link Peta, Rute, Kuis... -->
		</div>
	</div>
</nav>