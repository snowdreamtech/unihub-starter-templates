<template>
  <div class="min-h-screen p-3 sm:p-4" :style="{ backgroundColor: 'var(--bg-primary)', color: 'var(--text-primary)' }">
    <header
      class="flex flex-col sm:flex-row sm:items-center justify-between gap-3 pb-3.5 mb-4 border-b"
      :style="{ borderColor: 'var(--border-color)' }"
    >
      <div class="flex items-center gap-3">
        <div
          class="w-9 h-9 rounded-xl flex items-center justify-center shrink-0"
          :style="{ backgroundColor: 'var(--accent-light)', color: 'var(--accent)' }"
        >
          ★
        </div>
        <div>
          <h1 class="text-base sm:text-lg font-bold tracking-tight">UniHub Vue Bridge App</h1>
          <p class="text-xs" :style="{ color: 'var(--text-muted)' }">
            Theme: {{ isDark ? "dark" : "light" }} · Locale: {{ locale }}
          </p>
        </div>
      </div>
    </header>

    <section
      class="rounded-xl border p-4 space-y-3"
      :style="{ backgroundColor: 'var(--bg-card)', borderColor: 'var(--border-color)' }"
    >
      <p class="text-xs" :style="{ color: 'var(--text-muted)' }">
        Ready for UniHub theme tokens, OS dialogs, and VFS file picker.
      </p>
      <div class="flex flex-wrap gap-2">
        <button
          type="button"
          class="px-3 py-1.5 rounded-lg text-xs font-semibold text-white"
          :style="{ backgroundColor: 'var(--accent)' }"
          @click="sendToast"
        >
          Toast
        </button>
        <button
          type="button"
          class="px-3 py-1.5 rounded-lg text-xs border"
          :style="{ borderColor: 'var(--border-color)' }"
          @click="askConfirm"
        >
          Confirm
        </button>
        <button
          type="button"
          class="px-3 py-1.5 rounded-lg text-xs border"
          :style="{ borderColor: 'var(--border-color)' }"
          @click="pickFile"
        >
          File Picker
        </button>
      </div>
    </section>
  </div>
</template>

<script setup lang="ts">
import { useTheme } from "./composables/useTheme";

const { isDark, locale } = useTheme();

function sendToast() {
  window.UniHubBridge?.toast("success", "Hello from Vue Bridge App!");
}

async function askConfirm() {
  const ok = await window.UniHubBridge?.confirm("Proceed with this action?");
  window.UniHubBridge?.toast("info", `Confirmed: ${Boolean(ok)}`);
}

async function pickFile() {
  const res = await window.UniHubBridge?.openFilePicker({ multiple: false });
  if (res && !res.canceled && res.paths.length > 0) {
    window.UniHubBridge?.toast("info", `Picked: ${res.paths[0]}`);
  }
}
</script>
