<script>
	import { page } from '$app/state';
	import { resolve } from '$app/paths';

	const links = [
		{
			href: '/peta',
			label: 'Peta',
			icon: 'M9 20l-5.447-2.724A1 1 0 013 16.382V5.618a1 1 0 011.447-.894L9 7m0 13l6-3m-6 3V7m6 10l4.553 2.276A1 1 0 0021 18.382V7.618a1 1 0 00-.553-.894L15 4m0 13V4m0 0L9 7'
		},
		{
			href: '/rute',
			label: 'Rute',
			icon: 'M6 19a2 2 0 100-4 2 2 0 000 4zm12-10a2 2 0 100-4 2 2 0 000 4zM8 17h3a4 4 0 004-4V9'
		},
		{
			href: '/kuis',
			label: 'Kuis',
			icon: 'M12 14a4 4 0 100-8 4 4 0 000 8zm-3 2l-1 5 4-2 4 2-1-5'
		}
	];
</script>

<header class="sticky top-0 z-40 shadow-sm">
	<nav class="bg-[#FFFDF9]/95 backdrop-blur-md">
		<div class="mx-auto flex max-w-6xl items-center justify-between gap-4 px-4 py-3">
			<!-- Kiri: Logo Rumah Gadang + Judul Saja -->
			<a href={resolve('/peta')} class="group flex items-center gap-3">
				<div
					class="overflow-hidden rounded-xl border-2 border-[#D97706]/80 bg-[#FFF8EB] p-0.5 shadow-sm transition group-hover:scale-105"
				>
					<img
						src="/rumah-gadang.png"
						alt="Logo Rumah Gadang"
						class="h-10 w-10 rounded-lg object-cover"
					/>
				</div>
				<span class="text-xl font-extrabold tracking-tight text-[#4A0E0E]">
					Literasi Minang
				</span>
			</a>

			<!-- Kanan: Kapsul Navigasi (Peta, Rute, Kuis) -->
			<div
				class="flex items-center gap-1 rounded-full border border-[#E7D3B7] bg-white/90 p-1 shadow-[0_1px_4px_rgba(0,0,0,0.04)]"
			>
				{#each links as link (link.href)}
					{@const isActive = page.url.pathname.startsWith(link.href)}
					<a
						href={resolve(link.href)}
						class={isActive
							? 'flex items-center gap-1.5 rounded-full bg-gradient-to-r from-[#7F1D1D] to-[#C46218] px-4 py-1.5 text-sm font-semibold text-white shadow-sm transition'
							: 'flex items-center gap-1.5 rounded-full px-4 py-1.5 text-sm font-medium text-stone-700 transition hover:bg-amber-50 hover:text-[#7F1D1D]'}
					>
						<svg
							class="h-4 w-4 shrink-0"
							fill="none"
							viewBox="0 0 24 24"
							stroke="currentColor"
							stroke-width="2"
							stroke-linecap="round"
							stroke-linejoin="round"
							aria-hidden="true"
						>
							<path d={link.icon} />
						</svg>
						<span>{link.label}</span>
					</a>
				{/each}
			</div>
		</div>
	</nav>

	<!-- Pita Motif Songket/Batik Emas-Merah (motif langsung di atas warna gradasi) -->
	<div class="relative h-5 w-full overflow-hidden border-y border-[#B45309]/70 bg-gradient-to-r from-[#6B0F0F] via-[#9B2C16] to-[#C46218]">
		<div
			class="h-full w-full"
			style="background-image: url(&quot;data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='24' height='20' viewBox='0 0 24 20'%3E%3Cpath d='M12 2L21 10L12 18L3 10Z' fill='none' stroke='%23FDE68A' stroke-width='1.5'/%3E%3Cpath d='M12 5.5L17 10L12 14.5L7 10Z' fill='%23F59E0B' fill-opacity='0.7'/%3E%3Ccircle cx='12' cy='10' r='1.5' fill='%23FEF3C7'/%3E%3Ccircle cx='0' cy='10' r='1.3' fill='%23FDE68A'/%3E%3Ccircle cx='24' cy='10' r='1.3' fill='%23FDE68A'/%3E%3C/svg%3E&quot;); background-size: 24px 20px; background-repeat: repeat-x; background-position: center;"
		></div>
	</div>
</header>