"use client";

import { useCallback, useEffect, useRef, useState } from "react";
import { useLocale } from "@/i18n/LocaleProvider";
import { createClient } from "@/lib/supabase/client";
import type { Card as CardType, InteractionAction, Profile } from "@/lib/types";
import { Header } from "./Header";
import { IdeaCard } from "./Card";

export function Feed({
  initialCards,
  profile,
}: {
  initialCards: CardType[];
  profile: Profile | null;
}) {
  const { t } = useLocale();
  const [streak, setStreak] = useState(profile?.streak_count ?? 0);
  const containerRef = useRef<HTMLDivElement>(null);
  const viewedRef = useRef<Set<string>>(new Set());

  // Logs an interaction and syncs the streak returned by the DB function.
  const logInteraction = useCallback(
    async (
      cardId: string,
      action: InteractionAction,
      guessValue?: string | null
    ) => {
      const supabase = createClient();
      const { data, error } = await supabase.rpc("log_interaction", {
        p_card_id: cardId,
        p_action: action,
        p_guess_value: guessValue ?? null,
      });
      if (!error && typeof data === "number") {
        setStreak(data);
      }
    },
    []
  );

  // Log "viewed" once per card when it enters the viewport.
  useEffect(() => {
    const root = containerRef.current;
    if (!root) return;

    const observer = new IntersectionObserver(
      (entries) => {
        for (const entry of entries) {
          const id = (entry.target as HTMLElement).dataset.cardId;
          if (entry.isIntersecting && entry.intersectionRatio >= 0.6 && id) {
            if (!viewedRef.current.has(id)) {
              viewedRef.current.add(id);
              logInteraction(id, "viewed");
            }
          }
        }
      },
      { root, threshold: [0.6] }
    );

    const nodes = root.querySelectorAll("[data-card-id]");
    nodes.forEach((n) => observer.observe(n));
    return () => observer.disconnect();
  }, [initialCards, logInteraction]);

  if (initialCards.length === 0) {
    return (
      <main className="relative min-h-[100dvh]">
        <Header streak={streak} />
        <div className="flex min-h-[100dvh] flex-col items-center justify-center px-8 text-center">
          <div className="mb-3 text-5xl">🗂️</div>
          <h2 className="text-xl font-bold">{t.emptyFeed}</h2>
          <p className="mt-2 text-sm text-sand/60">{t.emptyFeedDetail}</p>
        </div>
      </main>
    );
  }

  return (
    <main className="relative h-[100dvh] overflow-hidden">
      <Header streak={streak} />
      <div
        ref={containerRef}
        className="snap-feed h-[100dvh] overflow-y-scroll"
      >
        {initialCards.map((card) => (
          <IdeaCard key={card.id} card={card} onLog={logInteraction} />
        ))}

        {/* Caught-up end card */}
        <section className="snap-card flex h-[100dvh] flex-col items-center justify-center px-8 text-center">
          <div className="mb-3 text-5xl">🎉</div>
          <h2 className="text-xl font-bold">{t.caughtUp}</h2>
          <p className="mt-2 text-sm text-sand/60">{t.caughtUpDetail}</p>
        </section>
      </div>
    </main>
  );
}
