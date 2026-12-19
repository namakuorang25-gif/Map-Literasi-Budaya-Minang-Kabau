import svelte from "eslint-plugin-svelte";
import eslintConfigPrettier from "eslint-config-prettier/flat";

export default [
  {
    ignores: [
      "node_modules/**",
      ".svelte-kit/**",
      "build/**",
      "dist/**",
      "coverage/**",
      "static/**",
    ],
  },

  ...svelte.configs["flat/recommended"],

  {
    rules: {
      "svelte/no-navigation-without-resolve": "off",
    },
  },

  {
    files: ["src/**/*.js", "scripts/**/*.js", "test-*.js"],
    languageOptions: {
      ecmaVersion: "latest",
      sourceType: "module",
    },
    rules: {
      "no-unused-vars": "warn",
    },
  },

  eslintConfigPrettier,
];
