<template>
  <div style="padding: 16px; font-family: system-ui, sans-serif">
    <h3>{{ dict.title }}</h3>
    <p>{{ dict.theme }}: {{ theme }} · {{ dict.slot }}: settings_tab</p>
  </div>
</template>

<script setup lang="ts">
import { computed, ref, onMounted } from "vue";

const messages: Record<string, { title: string; theme: string; slot: string }> = {
  "en-US": {
    "title": "Sites Demo Plugin",
    "theme": "Theme",
    "slot": "Host slot"
  },
  "zh-CN": {
    "title": "网站管理示例插件",
    "theme": "主题",
    "slot": "宿主插槽"
  },
  "zh-TW": {
    "title": "網站管理範例外掛",
    "theme": "主題",
    "slot": "宿主插槽"
  },
  "ja-JP": {
    "title": "サイトデモプラグイン",
    "theme": "テーマ",
    "slot": "ホストスロット"
  },
  "ko-KR": {
    "title": "사이트 데모 플러그인",
    "theme": "테마",
    "slot": "호스트 슬롯"
  },
  "de-DE": {
    "title": "Websites-Demo-Plugin",
    "theme": "Design",
    "slot": "Host-Slot"
  },
  "es-ES": {
    "title": "Plugin Demo de Sitios",
    "theme": "Tema",
    "slot": "Ranura de host"
  },
  "fr-FR": {
    "title": "Plugin Démo Sites",
    "theme": "Thème",
    "slot": "Emplacement hôte"
  },
  "it-IT": {
    "title": "Plugin Demo Siti",
    "theme": "Tema",
    "slot": "Slot host"
  },
  "pt-BR": {
    "title": "Plugin Demo de Sites",
    "theme": "Tema",
    "slot": "Slot do host"
  },
  "ru-RU": {
    "title": "Демо-плагин Сайтов",
    "theme": "Тема",
    "slot": "Слот хоста"
  }
};

const theme = ref("light");
const locale = ref(new URLSearchParams(window.location.search).get("locale") || "en-US");
const dict = computed(() => {
  if (messages[locale.value]) return messages[locale.value];
  const low = locale.value.toLowerCase();
  if (low.startsWith("zh-tw") || low.startsWith("zh-hk")) return messages["zh-TW"];
  if (low.startsWith("zh")) return messages["zh-CN"];
  const pref = low.split("-")[0] + "-";
  const match = Object.keys(messages).find((k) => k.toLowerCase().startsWith(pref));
  return match ? messages[match] : messages["en-US"];
});

onMounted(() => {
  const bridge = (
    window as unknown as {
      UniHubBridge?: {
        initPlugin: (cb: (d: { theme?: string; locale?: string }) => void) => void;
        on: (evt: string, cb: (val: string) => void) => void;
      };
    }
  ).UniHubBridge;
  bridge?.initPlugin((data) => {
    if (data?.theme) theme.value = data.theme;
    if (data?.locale) locale.value = data.locale;
  });
  bridge?.on("theme_change", (val) => {
    if (val) theme.value = val;
  });
  bridge?.on("locale_change", (val) => {
    if (val) locale.value = val;
  });
});
</script>
