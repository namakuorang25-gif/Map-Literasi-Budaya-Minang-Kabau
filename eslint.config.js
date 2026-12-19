import prettier from 'eslint-config-prettier';
import svelte from 'eslint-plugin-svelte';

export default [
	{
		ignores: ['build/**', 'node_modules/**', '.svelte-kit/**', 'static/**']
	},
	...svelte.configs['flat/recommended'],
	{
		rules: {
			'svelte/no-navigation-without-resolve': 'off'
		}
	},
	prettier
];
