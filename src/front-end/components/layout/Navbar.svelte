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

<<<<<<< HEAD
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
=======
<nav aria-label="Navigasi utama" class="border-b border-amber-100 bg-[#fffdf8]">
	<div
		class="mx-auto flex max-w-6xl flex-wrap items-center justify-between gap-x-3 gap-y-2 px-3 py-3 sm:flex-nowrap sm:gap-3 sm:px-4"
	>
		<a href="/peta" class="flex items-center gap-3 font-extrabold text-[#641811]">
			<span
				class="flex h-12 w-12 shrink-0 items-center justify-center rounded-xl border-2 border-amber-700/80 bg-white shadow-sm"
			>
				<img
					src="/icons3d/rumah-gadang-marker.png"
					alt=""
					class="h-10 w-10 object-contain"
				/>
			</span>
			<span class="whitespace-nowrap text-base sm:text-xl">Literasi Minang</span>
		</a>
		<div
			class="ml-auto flex shrink-0 items-center gap-1 rounded-full border border-amber-100 bg-white p-1 shadow-sm sm:gap-2"
		>
			{#each links as link (link.href)}
				{@const active =
					link.href === '/peta'
						? page.url.pathname === '/peta' || page.url.pathname.startsWith('/peta/')
						: page.url.pathname === link.href}
				<a
					href={link.href}
					aria-current={active ? 'page' : undefined}
					class={`inline-flex items-center gap-1.5 whitespace-nowrap rounded-full px-2.5 py-2 text-xs font-medium transition-colors sm:gap-2 sm:px-4 sm:text-sm ${
						active
							? 'bg-gradient-to-r from-[#8B1E17] to-[#C46218] text-white shadow-sm'
							: 'text-stone-700 hover:bg-amber-50 hover:text-[#641811]'
					}`}
				>
					{#if link.href === '/peta'}
						<svg
							aria-hidden="true"
							class="h-4 w-4 shrink-0"
							viewBox="0 0 24 24"
							fill="none"
							stroke="currentColor"
							stroke-width="1.8"
							stroke-linecap="round"
							stroke-linejoin="round"
						>
							<path d="m3 6 6-3 6 3 6-3v15l-6 3-6-3-6 3V6Z" />
							<path d="M9 3v15m6-12v15" />
						</svg>
					{:else if link.href === '/rute'}
						<svg
							aria-hidden="true"
							class="h-4 w-4 shrink-0"
							viewBox="0 0 24 24"
							fill="none"
							stroke="currentColor"
							stroke-width="1.8"
							stroke-linecap="round"
							stroke-linejoin="round"
						>
							<circle cx="6" cy="6" r="2" />
							<circle cx="18" cy="18" r="2" />
							<path d="M8 6h3a5 5 0 0 1 5 5v2a5 5 0 0 0 2 4" />
						</svg>
					{:else}
						<svg
							aria-hidden="true"
							class="h-4 w-4 shrink-0"
							viewBox="0 0 24 24"
							fill="none"
							stroke="currentColor"
							stroke-width="1.8"
							stroke-linecap="round"
							stroke-linejoin="round"
						>
							<circle cx="12" cy="8" r="3" />
							<path d="M5 20a7 7 0 0 1 14 0m-7-8v3m-1.5-1.5h3" />
						</svg>
					{/if}
					{link.label}
				</a>
			{/each}
>>>>>>> 7492f17 (setengah jalan front end)
		</div>
	</nav>

	<!-- Pita Motif Songket/Batik Emas-Merah (motif langsung di atas warna gradasi) -->
	<div class="relative h-5 w-full overflow-hidden border-y border-[#B45309]/70 bg-gradient-to-r from-[#6B0F0F] via-[#9B2C16] to-[#C46218]">
		<div
			class="h-full w-full"
			style="background-image: url(&quot;data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='24' height='20' viewBox='0 0 24 20'%3E%3Cpath d='M12 2L21 10L12 18L3 10Z' fill='none' stroke='%23FDE68A' stroke-width='1.5'/%3E%3Cpath d='M12 5.5L17 10L12 14.5L7 10Z' fill='%23F59E0B' fill-opacity='0.7'/%3E%3Ccircle cx='12' cy='10' r='1.5' fill='%23FEF3C7'/%3E%3Ccircle cx='0' cy='10' r='1.3' fill='%23FDE68A'/%3E%3Ccircle cx='24' cy='10' r='1.3' fill='%23FDE68A'/%3E%3C/svg%3E&quot;); background-size: 24px 20px; background-repeat: repeat-x; background-position: center;"
		></div>
	</div>
<<<<<<< HEAD
</header>
=======
	<div class="songket-nav-divider" aria-hidden="true"></div>
</nav>
>>>>>>> 7492f17 (setengah jalan front end)
