"use client";

import { useState } from "react";
import { LOCALES, LOCALE_LABELS, LOCALE_SHORT } from "@/i18n/config";
import { useLocale } from "@/i18n/LocaleProvider";

// Compact header control to switch UI + card language live.
export function LocaleSwitcher() {
  const { locale, setLocale } = useLocale();
  const [open, setOpen] = useState(false);

  return (
    <div className="relative">
      <button
        onClick={() => setOpen((v) => !v)}
        className="flex items-center gap-1.5 rounded-full border border-sand/20 bg-sand/5 px-3 py-1.5 text-sm font-medium transition hover:bg-sand/10"
        aria-haspopup="listbox"
        aria-expanded={open}
      >
        <span>🌐</span>
        <span>{LOCALE_SHORT[locale]}</span>
      </button>

      {open && (
        <>
          <div
            className="fixed inset-0 z-10"
            onClick={() => setOpen(false)}
            aria-hidden
          />
          <ul
            role="listbox"
            className="absolute end-0 z-20 mt-2 w-40 overflow-hidden rounded-xl border border-sand/15 bg-[#241f3d] shadow-xl"
          >
            {LOCALES.map((l) => (
              <li key={l}>
                <button
                  role="option"
                  aria-selected={l === locale}
                  onClick={() => {
                    setLocale(l);
                    setOpen(false);
                  }}
                  className={`flex w-full items-center justify-between px-4 py-2.5 text-sm transition hover:bg-sand/10 ${
                    l === locale ? "text-flame" : "text-sand"
                  }`}
                >
                  <span>{LOCALE_LABELS[l]}</span>
                  {l === locale && <span>✓</span>}
                </button>
              </li>
            ))}
          </ul>
        </>
      )}
    </div>
  );
}
