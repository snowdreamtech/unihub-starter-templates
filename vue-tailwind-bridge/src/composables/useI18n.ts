import { computed } from "vue";
import { useTheme } from "./useTheme";
import enUS from "../locales/en-US.json";
import zhCN from "../locales/zh-CN.json";
import zhTW from "../locales/zh-TW.json";
import jaJP from "../locales/ja-JP.json";
import koKR from "../locales/ko-KR.json";
import deDE from "../locales/de-DE.json";
import esES from "../locales/es-ES.json";
import frFR from "../locales/fr-FR.json";
import itIT from "../locales/it-IT.json";
import ptBR from "../locales/pt-BR.json";
import ruRU from "../locales/ru-RU.json";

const messages: Record<string, Record<string, string>> = {
  "en-US": enUS,
  "zh-CN": zhCN,
  "zh-TW": zhTW,
  "ja-JP": jaJP,
  "ko-KR": koKR,
  "de-DE": deDE,
  "es-ES": esES,
  "fr-FR": frFR,
  "it-IT": itIT,
  "pt-BR": ptBR,
  "ru-RU": ruRU,
};

export function useI18n() {
  const { locale } = useTheme();
  const dict = computed(() => {
    if (messages[locale.value]) return messages[locale.value];
    const lower = locale.value.toLowerCase();
    if (lower.startsWith("zh-tw") || lower.startsWith("zh-hk")) return zhTW;
    if (lower.startsWith("zh")) return zhCN;
    const prefix = lower.split("-")[0];
    const match = Object.keys(messages).find((k) => k.toLowerCase().startsWith(prefix + "-"));
    return match ? messages[match] : enUS;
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
