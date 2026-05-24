import { defineConfig } from "vite"
import { svelte } from "@sveltejs/vite-plugin-svelte"
import UnoCSS from "@unocss/vite"
import { resolve } from "path"

export default defineConfig({
  plugins: [
    UnoCSS(),
    svelte(),
  ],
  resolve: {
    alias: {
      $lib: resolve("./src/lib"),
      $components: resolve("./src/lib/components"),
      $sections: resolve("./src/lib/sections"),
      $stores: resolve("./src/lib/stores"),
      $styles: resolve("./src/lib/styles"),
    },
  },
  build: {
    outDir: "dist",
    target: "esnext",
  },
  server: {
    port: 5173,
    proxy: {
      "/api": "http://localhost:8000",
    },
  },
})
