import { ref } from "vue";

function detectInitialLocale(): string {
  try {
    const p = new URLSearchParams(window.location.search).get("locale");
    if (p) return p;
  } catch {
    // ignore
  }
  return document.documentElement.lang || "en-US";
}

const isDark = ref(document.documentElement.classList.contains("dark"));
const locale = ref(detectInitialLocale());
let initialized = false;

function applyDomTheme(theme: "light" | "dark") {
  isDark.value = theme === "dark";
  document.documentElement.setAttribute("data-theme", theme);
  document.documentElement.classList.toggle("dark", theme === "dark");
}

export function useTheme() {
  if (!initialized) {
    initialized = true;
    const bridge = window.UniHubBridge;
    if (bridge) {
      bridge.initPlugin((initData) => {
        if (initData?.theme) applyDomTheme(initData.theme);
        if (initData?.locale) locale.value = initData.locale;
      });
      bridge.on("theme_change", (theme) => {
        if (theme === "dark" || theme === "light") applyDomTheme(theme);
      });
      bridge.on("locale_change", (loc) => {
        if (typeof loc === "string" && loc) locale.value = loc;
      });
    }
  }
  return { isDark, locale };
}
