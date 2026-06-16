"use client";

import { useRouter } from "next/navigation";
import { useLocale } from "@/i18n/LocaleProvider";
import { createClient } from "@/lib/supabase/client";
import { LocaleSwitcher } from "./LocaleSwitcher";

// Top bar: brand, streak flame, locale switcher, sign-out.
export function Header({ streak }: { streak: number }) {
  const { t } = useLocale();
  const router = useRouter();

  async function signOut() {
    const supabase = createClient();
    await supabase.auth.signOut();
    router.replace("/login");
  }

  return (
    <header className="absolute inset-x-0 top-0 z-30 flex items-center justify-between bg-gradient-to-b from-ink/90 to-transparent px-4 pb-6 pt-4">
      <button
        onClick={signOut}
        title={t.signOut}
        className="text-lg font-bold tracking-tight"
      >
        {t.appName} <span className="text-flame">ﻑ</span>
      </button>

      <div className="flex items-center gap-2.5">
        <div
          className="flex items-center gap-1 rounded-full bg-flame/15 px-3 py-1.5 text-sm font-bold text-flame"
          title={`${streak} ${t.streakDays} ${t.streak}`}
          aria-label={`${t.streak}: ${streak} ${t.streakDays}`}
        >
          <span className={streak > 0 ? "animate-pop" : "opacity-60"}>🔥</span>
          <span>{streak}</span>
        </div>
        <LocaleSwitcher />
      </div>
    </header>
  );
}
