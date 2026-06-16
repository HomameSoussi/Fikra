import { redirect } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import { Feed } from "@/components/Feed";
import type { Card, Profile } from "@/lib/types";

export const dynamic = "force-dynamic";

export default async function FeedPage() {
  const supabase = createClient();

  const {
    data: { user },
  } = await supabase.auth.getUser();

  if (!user) {
    redirect("/login");
  }

  // Fetch the profile (created by trigger on signup) and the cards in parallel.
  const [{ data: profile }, { data: cards }] = await Promise.all([
    supabase.from("profiles").select("*").eq("id", user.id).single(),
    supabase
      .from("cards")
      .select("*")
      .order("created_at", { ascending: true }),
  ]);

  return (
    <Feed
      initialCards={(cards ?? []) as Card[]}
      profile={(profile ?? null) as Profile | null}
    />
  );
}
