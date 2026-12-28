<template>
  <div style="padding: 16px; font-family: system-ui, sans-serif">
    <h3>Sites Demo Plugin</h3>
    <p>Theme: {{ theme }} · Host slot: settings_tab</p>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from "vue";

const theme = ref("light");

onMounted(() => {
  const bridge = (window as unknown as { UniHubBridge?: { initPlugin: (cb: (d: { theme?: string }) => void) => void } }).UniHubBridge;
  bridge?.initPlugin((data) => {
    if (data?.theme) theme.value = data.theme;
  });
});
</script>
