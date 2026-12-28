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
          <h1 class="text-base sm:text-lg font-bold tracking-tight">{{ t("title") }}</h1>
          <p class="text-xs" :style="{ color: 'var(--text-muted)' }">
            {{ t("themeLabel") }}: {{ isDark ? t("themeDark") : t("themeLight") }} · {{ t("localeLabel") }}: {{ locale }}
          </p>
        </div>
      </div>
    </header>

    <section
      class="rounded-xl border p-4 space-y-3"
      :style="{ backgroundColor: 'var(--bg-card)', borderColor: 'var(--border-color)' }"
    >
      <p class="text-xs" :style="{ color: 'var(--text-muted)' }">
        {{ t("readyDesc") }}
      </p>
      <div class="flex flex-wrap gap-2">
        <button
          type="button"
          class="px-3 py-1.5 rounded-lg text-xs font-semibold text-white"
          :style="{ backgroundColor: 'var(--accent)' }"
          @click="sendToast"
        >
          {{ t("btnToast") }}
        </button>
        <button
          type="button"
          class="px-3 py-1.5 rounded-lg text-xs border"
          :style="{ borderColor: 'var(--border-color)' }"
          @click="askConfirm"
        >
          {{ t("btnConfirm") }}
        </button>
        <button
          type="button"
          class="px-3 py-1.5 rounded-lg text-xs border"
          :style="{ borderColor: 'var(--border-color)' }"
          @click="pickFile"
        >
          {{ t("btnFilePicker") }}
        </button>
      </div>
    </section>
  </div>
</template>

<script setup lang="ts">
import { useTheme } from "./composables/useTheme";
import { useI18n } from "./composables/useI18n";

const { isDark, locale } = useTheme();
const { t } = useI18n();

function sendToast() {
  window.UniHubBridge?.toast("success", t("toastHello"));
}

async function askConfirm() {
  const ok = await window.UniHubBridge?.confirm(t("confirmPrompt"));
  window.UniHubBridge?.toast("info", t("confirmedMsg", { value: String(Boolean(ok)) }));
}

async function pickFile() {
  const res = await window.UniHubBridge?.openFilePicker({ multiple: false });
  if (res && !res.canceled && res.paths.length > 0) {
    window.UniHubBridge?.toast("info", t("pickedMsg", { path: res.paths[0] }));
  }
}
</script>
