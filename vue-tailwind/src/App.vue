<template>
  <main class="min-h-screen p-6 flex items-center justify-center">
    <div class="max-w-md w-full rounded-2xl border border-slate-200 dark:border-slate-800 p-6 space-y-3">
      <h1 class="text-lg font-bold">Vue 3 + Tailwind .uni App</h1>
      <p class="text-sm text-slate-500 dark:text-slate-400">
        Standalone template configured with Vite <code class="font-mono">outDir: "web"</code>.
      </p>
      <button
        type="button"
        class="px-4 py-2 rounded-lg bg-sky-600 hover:bg-sky-700 text-white text-sm font-medium"
        @click="count++"
      >
        Count: {{ count }}
      </button>
    </div>
  </main>
</template>

<script setup lang="ts">
import { ref } from "vue";

const count = ref(0);
</script>
