<script>
	import { page } from '$app/state';
	import { resolve } from '$app/paths';

	const links = [
		{
			href: '/peta',
			label: 'Peta',
			cornerClass: 'rounded-l-full rounded-r-none',
			paddingClass: 'pl-3 pr-[10px] sm:pl-4 sm:pr-[14px]',
			icon: 'M9 20l-5.447-2.724A1 1 0 013 16.382V5.618a1 1 0 011.447-.894L9 7m0 13l6-3m-6 3V7m6 10l4.553 2.276A1 1 0 0021 18.382V7.618a1 1 0 00-.553-.894L15 4m0 13V4m0 0L9 7'
		},
		{
			href: '/rute',
			label: 'Rute',
			cornerClass: 'rounded-none',
			paddingClass: 'px-[10px] sm:px-[14px]',
			icon: 'M6 19a2 2 0 100-4 2 2 0 000 4zm12-10a2 2 0 100-4 2 2 0 000 4zM8 17h3a4 4 0 004-4V9'
		},
		{
			href: '/kuis',
			label: 'Kuis',
			cornerClass: 'rounded-l-none rounded-r-full',
			paddingClass: 'pl-[10px] pr-3 sm:pl-[14px] sm:pr-4',
			icon: 'M12 14a4 4 0 100-8 4 4 0 000 8zm-3 2l-1 5 4-2 4 2-1-5'
		}
	];
</script>

<header class="sticky top-0 z-40 shadow-sm">
	<nav aria-label="Navigasi utama" class="bg-[#FFFDF9]/95 backdrop-blur-md">
		<div
			class="mx-auto flex max-w-6xl flex-wrap items-center justify-between gap-x-4 gap-y-2 px-3 py-3 sm:flex-nowrap sm:px-4"
		>
			<a href={resolve('/peta')} class="group flex items-center gap-3">
				<div
					class="overflow-hidden rounded-xl border-2 border-[#D97706]/80 bg-[#FFF8EB] p-0.5 shadow-sm transition group-hover:scale-105"
				>
					<img
						src="/logo/ikon-peta-minangkabau.png"
						alt=""
						class="h-10 w-10 rounded-lg object-contain"
					/>
				</div>
				<span class="whitespace-nowrap text-xl font-extrabold tracking-tight text-[#4A0E0E]">
					Literasi Minang
				</span>
			</a>

			<div
				class="ml-auto flex shrink-0 items-center gap-1 rounded-full border border-[#E7D3B7] bg-white/90 p-1 shadow-[0_1px_4px_rgba(0,0,0,0.04)]"
			>
				{#each links as link (link.href)}
					{@const isActive =
						link.href === '/peta'
							? page.url.pathname === '/peta' || page.url.pathname.startsWith('/peta/')
							: page.url.pathname === link.href}
					<a
						href={resolve(link.href)}
						aria-current={isActive ? 'page' : undefined}
						class={isActive
							? `flex items-center gap-1.5 whitespace-nowrap tracking-[0.02em] ${link.cornerClass} ${link.paddingClass} bg-gradient-to-r from-[#7F1D1D] to-[#C46218] py-1.5 text-xs font-semibold text-white shadow-sm transition sm:text-sm`
							: `flex items-center gap-1.5 whitespace-nowrap tracking-[0.02em] ${link.cornerClass} ${link.paddingClass} py-1.5 text-xs font-medium text-stone-700 transition hover:bg-amber-50 hover:text-[#7F1D1D] sm:text-sm`}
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
	<div class="songket-nav-divider" aria-hidden="true"></div>
</header>
