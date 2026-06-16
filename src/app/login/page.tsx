"use client";

import { useState } from "react";
import { useLocale } from "@/i18n/LocaleProvider";
import { createClient } from "@/lib/supabase/client";
import { LocaleSwitcher } from "@/components/LocaleSwitcher";

export default function LoginPage() {
  const { t } = useLocale();
  const [email, setEmail] = useState("");
  const [status, setStatus] = useState<"idle" | "sending" | "sent" | "error">(
    "idle"
  );

  const siteUrl =
    process.env.NEXT_PUBLIC_SITE_URL ??
    (typeof window !== "undefined" ? window.location.origin : "");

  async function handleSubmit(e: React.FormEvent) {
    e.preventDefault();
    if (!email) return;
    setStatus("sending");

    const supabase = createClient();
    const { error } = await supabase.auth.signInWithOtp({
      email,
      options: { emailRedirectTo: `${siteUrl}/auth/callback` },
    });

    setStatus(error ? "error" : "sent");
  }

  return (
    <main className="flex min-h-[100dvh] flex-col bg-gradient-to-b from-ink to-[#241f3d]">
      <header className="flex items-center justify-between px-5 py-4">
        <span className="text-xl font-bold tracking-tight">
          {t.appName} <span className="text-flame">ﻑ</span>
        </span>
        <LocaleSwitcher />
      </header>

      <div className="flex flex-1 items-center justify-center px-6">
        <div className="w-full max-w-sm">
          <div className="mb-8 text-center">
            <div className="mb-3 inline-flex h-16 w-16 items-center justify-center rounded-2xl bg-flame/20 text-3xl">
              💡
            </div>
            <h1 className="text-2xl font-bold">{t.signInTitle}</h1>
            <p className="mt-2 text-sm text-sand/70">{t.tagline}</p>
          </div>

          {status === "sent" ? (
            <div className="rounded-2xl border border-teal/40 bg-teal/10 p-5 text-center">
              <div className="mb-2 text-3xl">📬</div>
              <p className="font-semibold text-teal">{t.magicLinkSent}</p>
              <p className="mt-1 text-sm text-sand/70">
                {t.magicLinkSentDetail}
              </p>
            </div>
          ) : (
            <form onSubmit={handleSubmit} className="space-y-4">
              <p className="text-center text-sm text-sand/70">
                {t.signInSubtitle}
              </p>
              <div>
                <label
                  htmlFor="email"
                  className="mb-1.5 block text-sm font-medium text-sand/80"
                >
                  {t.emailLabel}
                </label>
                <input
                  id="email"
                  type="email"
                  required
                  autoComplete="email"
                  value={email}
                  onChange={(e) => setEmail(e.target.value)}
                  placeholder={t.emailPlaceholder}
                  className="w-full rounded-xl border border-sand/20 bg-sand/5 px-4 py-3 text-sand placeholder-sand/40 outline-none transition focus:border-flame focus:ring-2 focus:ring-flame/30"
                />
              </div>
              <button
                type="submit"
                disabled={status === "sending"}
                className="w-full rounded-xl bg-flame px-4 py-3 font-semibold text-white transition hover:bg-flame/90 disabled:opacity-60"
              >
                {status === "sending" ? t.sending : t.sendMagicLink}
              </button>
              {status === "error" && (
                <p className="text-center text-sm text-red-400">{t.authError}</p>
              )}
            </form>
          )}
        </div>
      </div>
    </main>
  );
}
