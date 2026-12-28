import { defineConfig } from "vite";
import vue from "@vitejs/plugin-vue";

export default defineConfig({
  base: "./",
  publicDir: false,
  plugins: [vue()],
  build: {
    outDir: "web",
    emptyOutDir: true,
  },
});
