import { computed } from "vue";
import { useTheme } from "./useTheme";
import enUS from "../locales/en-US.json";
import zhCN from "../locales/zh-CN.json";

const messages: Record<string, Record<string, string>> = {
  "en-US": enUS,
  "zh-CN": zhCN,
};

export function useI18n() {
  const { locale } = useTheme();
  const dict = computed(() => {
    if (messages[locale.value]) return messages[locale.value];
    if (locale.value.toLowerCase().startsWith("zh")) return zhCN;
    return enUS;
  });

  function t(key: string, params?: Record<string, string | number>): string {
    let text = dict.value[key] ?? enUS[key as keyof typeof enUS] ?? key;
    if (params) {
      for (const [k, v] of Object.entries(params)) {
        text = text.replace(`{${k}}`, String(v));
      }
    }
    return text;
  }

  return { locale, t };
}
