import type { Locale } from "@/i18n/config";

// Per-locale text blob stored in jsonb columns (teaser / reveal).
export type LocalizedText = Record<Locale, string>;

// Per-locale array of options (multiple_choice).
export type LocalizedOptions = Record<Locale, string[]>;

export type GuessType = "number" | "multiple_choice" | "reveal_only";

export type InteractionAction =
  | "viewed"
  | "guessed"
  | "revealed"
  | "voted_useful"
  | "voted_inspiring";

export type Card = {
  id: string;
  topic: string;
  teaser: LocalizedText;
  reveal: LocalizedText;
  guess_type: GuessType;
  guess_options: LocalizedOptions | null;
  guess_answer: string | null;
  source: string | null;
  created_at: string;
};

export type Profile = {
  id: string;
  display_name: string | null;
  locale: Locale;
  streak_count: number;
  last_active_date: string | null;
  created_at: string;
};

export type Interaction = {
  id: string;
  user_id: string;
  card_id: string;
  action: InteractionAction;
  guess_value: string | null;
  created_at: string;
};

// Minimal Database typing for the Supabase client generics.
export type Database = {
  public: {
    Tables: {
      cards: {
        Row: Card;
        Insert: Partial<Card>;
        Update: Partial<Card>;
        Relationships: [];
      };
      profiles: {
        Row: Profile;
        Insert: Partial<Profile> & { id: string };
        Update: Partial<Profile>;
        Relationships: [];
      };
      interactions: {
        Row: Interaction;
        Insert: Partial<Interaction>;
        Update: Partial<Interaction>;
        Relationships: [];
      };
    };
    Views: Record<string, never>;
    Functions: {
      log_interaction: {
        Args: {
          p_card_id: string;
          p_action: InteractionAction;
          p_guess_value: string | null;
        };
        Returns: number;
      };
    };
    Enums: Record<string, never>;
    CompositeTypes: Record<string, never>;
  };
};
