// Supported locales for Fikra. Default = Darija (latin script).
export const LOCALES = ["ary", "ar", "fr", "en"] as const;

export type Locale = (typeof LOCALES)[number];

export const DEFAULT_LOCALE: Locale = "ary";

// Locales that render right-to-left.
export const RTL_LOCALES: Locale[] = ["ar"];

export function isRTL(locale: Locale): boolean {
  return RTL_LOCALES.includes(locale);
}

export function dir(locale: Locale): "rtl" | "ltr" {
  return isRTL(locale) ? "rtl" : "ltr";
}

// Human-readable labels shown in the locale switcher (each in its own language).
export const LOCALE_LABELS: Record<Locale, string> = {
  ary: "Darija",
  ar: "العربية",
  fr: "Français",
  en: "English",
};

export const LOCALE_SHORT: Record<Locale, string> = {
  ary: "DAR",
  ar: "ع",
  fr: "FR",
  en: "EN",
};

export function isLocale(value: string | null | undefined): value is Locale {
  return !!value && (LOCALES as readonly string[]).includes(value);
}
