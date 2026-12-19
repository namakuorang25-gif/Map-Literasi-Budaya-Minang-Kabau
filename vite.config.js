import adapter from '@sveltejs/adapter-node';
import { sveltekit } from '@sveltejs/kit/vite';
import tailwindcss from '@tailwindcss/vite';
import { defineConfig, loadEnv } from 'vite';

/**
 * Catatan SvelteKit 3:
 * - File `svelte.config.js` sudah tidak didukung dan akan memicu error jika ada.
 * - Semua konfigurasi SvelteKit dipindahkan ke plugin `sveltekit({ ... })` di file ini.
 * - Opsi `files.routes` masih berjalan tapi berstatus deprecated di SvelteKit 3.
 * - Opsi `files.lib` dan alias `$lib` sudah dihapus; gunakan subpath import `#lib/*`
 *   yang dikonfigurasi di `package.json` (`"imports"`).
 */
export default defineConfig(({ mode }) => {
	const fileEnv = loadEnv(mode, process.cwd(), '');
	for (const [key, value] of Object.entries(fileEnv)) {
		if (process.env[key] === undefined) process.env[key] = value;
	}

	return {
		plugins: [
			tailwindcss(),
			sveltekit({
				adapter: adapter(),
				files: {
					routes: 'src/router'
				}
			})
		]
	};
});
