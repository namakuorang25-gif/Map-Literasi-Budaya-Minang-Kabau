<script>
	import '../app.css';
	import Navbar from '#lib/components/layout/Navbar.svelte';
	import SplashScreen from '#lib/components/layout/SplashScreen.svelte';

	let { children } = $props();
</script>

<SplashScreen />
<div class="map-app-shell min-h-screen bg-[#fcf9f2] text-stone-800">
	<Navbar />
	<main class="map-app-main mx-auto max-w-6xl px-4 py-8">
		{@render children()}
	</main>
</div>

<style>
	:global(html:has(.peta-map-page)),
	:global(body:has(.peta-map-page)) {
		height: 100%;
		overflow: hidden;
	}

	:global(body:has(.peta-map-page) .map-app-shell) {
		display: flex;
		height: 100dvh;
		min-height: 0;
		flex-direction: column;
		overflow: hidden;
	}

	:global(body:has(.peta-map-page) .map-app-main) {
		display: flex;
		min-height: 0;
		width: 100%;
		flex: 1;
		flex-direction: column;
		max-width: none;
		margin-inline: 0;
		overflow: hidden;
		padding-block: 0.75rem;
		padding-inline: 0;
	}
</style>
