export interface UniHubInitPayload {
  theme: "light" | "dark";
  locale: string;
  isOverlay?: boolean;
  callerAppId?: string;
}

export interface UniHubBridgeAPI {
  initPlugin(onInit: (data: UniHubInitPayload) => void): void;
  getTheme(): "light" | "dark";
  getLocale(): string;
  toast(level: "success" | "info" | "warning" | "error", text: string): void;
  alert(optionsOrMessage: string | Record<string, unknown>): Promise<void>;
  confirm(optionsOrMessage: string | Record<string, unknown>): Promise<boolean>;
  prompt(optionsOrMessage: string | Record<string, unknown>, defaultValue?: string): Promise<string | null>;
  openFilePicker(options?: Record<string, unknown>): Promise<{
    canceled: boolean;
    entries: unknown[];
    paths: string[];
  }>;
  navigate(path: string): void;
  openExternal(url: string): void;
  isOverlay(): boolean;
  getCallerAppId(): string;
  onVisibilityChange(cb: (visible: boolean) => void): void;
  on(eventType: string, cb: (payload: unknown) => void): void;
}

declare global {
  interface Window {
    UniHubBridge?: UniHubBridgeAPI;
  }
}
