"use client";

import { useState } from "react";
import { useLocale } from "@/i18n/LocaleProvider";
import { isRTL } from "@/i18n/config";
import type { Card as CardType, InteractionAction } from "@/lib/types";

const TOPIC_ACCENT: Record<string, string> = {
  business: "bg-violet/20 text-violet",
  life: "bg-teal/20 text-teal",
  values: "bg-flame/20 text-flame",
  science: "bg-sky-500/20 text-sky-300",
};

export function IdeaCard({
  card,
  onLog,
}: {
  card: CardType;
  onLog: (
    cardId: string,
    action: InteractionAction,
    guessValue?: string | null
  ) => void;
}) {
  const { locale, t } = useLocale();
  const rtl = isRTL(locale);

  const [revealed, setRevealed] = useState(false);
  const [numberGuess, setNumberGuess] = useState("");
  const [selectedIndex, setSelectedIndex] = useState<number | null>(null);
  const [isCorrect, setIsCorrect] = useState<boolean | null>(null);
  const [votes, setVotes] = useState<{ useful: boolean; inspiring: boolean }>({
    useful: false,
    inspiring: false,
  });

  const teaser = card.teaser[locale] ?? card.teaser.en;
  const reveal = card.reveal[locale] ?? card.reveal.en;
  const options = card.guess_options?.[locale] ?? card.guess_options?.en ?? [];
  const topicLabel = t.topics[card.topic] ?? card.topic;

  function doReveal(guessValue?: string | null, correct?: boolean | null) {
    if (guessValue != null) {
      onLog(card.id, "guessed", guessValue);
    }
    if (correct != null) setIsCorrect(correct);
    setRevealed(true);
    onLog(card.id, "revealed");
  }

  function submitNumber(e: React.FormEvent) {
    e.preventDefault();
    if (numberGuess.trim() === "") return;
    const correct = Number(numberGuess) === Number(card.guess_answer);
    doReveal(numberGuess.trim(), correct);
  }

  function pickOption(index: number) {
    if (revealed) return;
    setSelectedIndex(index);
    const correct = index === Number(card.guess_answer);
    doReveal(options[index] ?? String(index), correct);
  }

  function vote(kind: "useful" | "inspiring") {
    if (votes[kind]) return;
    setVotes((v) => ({ ...v, [kind]: true }));
    onLog(
      card.id,
      kind === "useful" ? "voted_useful" : "voted_inspiring"
    );
  }

  return (
    <section
      data-card-id={card.id}
      className="snap-card relative flex h-[100dvh] flex-col justify-center px-6 pb-10 pt-20"
      dir={rtl ? "rtl" : "ltr"}
    >
      <div className="mx-auto flex w-full max-w-md flex-col">
        {/* Topic chip */}
        <span
          className={`mb-5 inline-flex w-fit items-center rounded-full px-3 py-1 text-xs font-semibold uppercase tracking-wide ${
            TOPIC_ACCENT[card.topic] ?? "bg-sand/15 text-sand"
          }`}
        >
          {topicLabel}
        </span>

        {/* Teaser */}
        <h2 className="text-2xl font-bold leading-snug sm:text-3xl">
          {teaser}
        </h2>

        {/* ---------- Interaction ---------- */}
        {!revealed && (
          <div className="mt-8">
            {card.guess_type === "number" && (
              <form onSubmit={submitNumber} className="space-y-3">
                <label className="block text-sm text-sand/70">
                  {t.yourGuess}
                </label>
                <div className="flex gap-2">
                  <input
                    type="number"
                    inputMode="numeric"
                    value={numberGuess}
                    onChange={(e) => setNumberGuess(e.target.value)}
                    placeholder={t.numberPlaceholder}
                    className="w-full rounded-xl border border-sand/20 bg-sand/5 px-4 py-3 text-lg outline-none focus:border-flame focus:ring-2 focus:ring-flame/30"
                  />
                  <button
                    type="submit"
                    className="shrink-0 rounded-xl bg-flame px-5 py-3 font-semibold text-white transition hover:bg-flame/90"
                  >
                    {t.submitGuess}
                  </button>
                </div>
              </form>
            )}

            {card.guess_type === "multiple_choice" && (
              <div className="space-y-2.5">
                <p className="text-sm text-sand/70">{t.yourGuess}</p>
                {options.map((opt, i) => (
                  <button
                    key={i}
                    onClick={() => pickOption(i)}
                    className="w-full rounded-xl border border-sand/20 bg-sand/5 px-4 py-3 text-start font-medium transition hover:border-flame hover:bg-flame/10"
                  >
                    {opt}
                  </button>
                ))}
              </div>
            )}

            {card.guess_type === "reveal_only" && (
              <button
                onClick={() => doReveal()}
                className="w-full rounded-xl bg-flame px-5 py-3.5 font-semibold text-white transition hover:bg-flame/90"
              >
                {t.reveal} ✨
              </button>
            )}
          </div>
        )}

        {/* ---------- Reveal ---------- */}
        {revealed && (
          <div className="mt-7 animate-reveal-in">
            {isCorrect !== null && (
              <p
                className={`mb-3 text-sm font-semibold ${
                  isCorrect ? "text-teal" : "text-flame"
                }`}
              >
                {isCorrect ? t.correct : t.notQuite}
                {!isCorrect && card.guess_answer && (
                  <span className="ms-1 text-sand/70">
                    {t.theAnswerWas}{" "}
                    {card.guess_type === "multiple_choice"
                      ? options[Number(card.guess_answer)]
                      : card.guess_answer}
                    .
                  </span>
                )}
              </p>
            )}

            <div className="rounded-2xl border border-sand/15 bg-sand/5 p-5">
              <p className="text-lg leading-relaxed">{reveal}</p>
              {card.source && (
                <p className="mt-3 text-xs text-sand/50">
                  {t.source}: {card.source}
                </p>
              )}
            </div>

            {/* Votes */}
            <div className="mt-5 flex gap-3">
              <button
                onClick={() => vote("useful")}
                disabled={votes.useful}
                className={`flex flex-1 items-center justify-center gap-2 rounded-xl border px-4 py-3 font-medium transition ${
                  votes.useful
                    ? "border-teal bg-teal/15 text-teal"
                    : "border-sand/20 bg-sand/5 hover:bg-sand/10"
                }`}
              >
                👍 {votes.useful ? t.voted : t.voteUseful}
              </button>
              <button
                onClick={() => vote("inspiring")}
                disabled={votes.inspiring}
                className={`flex flex-1 items-center justify-center gap-2 rounded-xl border px-4 py-3 font-medium transition ${
                  votes.inspiring
                    ? "border-flame bg-flame/15 text-flame"
                    : "border-sand/20 bg-sand/5 hover:bg-sand/10"
                }`}
              >
                🔥 {votes.inspiring ? t.voted : t.voteInspiring}
              </button>
            </div>
          </div>
        )}
      </div>

      {/* Swipe hint */}
      <div className="pointer-events-none absolute inset-x-0 bottom-4 text-center text-xs text-sand/40">
        {t.swipeHint} ↑
      </div>
    </section>
  );
}
