import { defineConfig } from "vitest/config"
import { resolve } from "path"

export default defineConfig({
  resolve: {
    alias: {
      $lib: resolve("./src/lib"),
      $components: resolve("./src/lib/components"),
      $sections: resolve("./src/lib/sections"),
      $stores: resolve("./src/lib/stores"),
      $styles: resolve("./src/lib/styles"),
    },
  },
  test: {
    environment: "node",
    include: ["src/**/*.test.ts"],
  },
})
