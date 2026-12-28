<template>
  <div style="padding: 16px; font-family: system-ui, sans-serif">
    <h3>{{ isZh ? "网站管理示例插件" : "Sites Demo Plugin" }}</h3>
    <p>{{ isZh ? "主题" : "Theme" }}: {{ theme }} · {{ isZh ? "宿主插槽" : "Host slot" }}: settings_tab</p>
  </div>
</template>

<script setup lang="ts">
import { computed, ref, onMounted } from "vue";

const theme = ref("light");
const locale = ref(new URLSearchParams(window.location.search).get("locale") || "en-US");
const isZh = computed(() => locale.value.toLowerCase().startsWith("zh"));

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
