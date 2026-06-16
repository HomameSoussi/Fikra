import type { Locale } from "./config";

// Lightweight UI string dictionary — one object per locale, no heavy i18n lib.
export type Dictionary = {
  appName: string;
  tagline: string;

  // Auth
  signInTitle: string;
  signInSubtitle: string;
  emailLabel: string;
  emailPlaceholder: string;
  sendMagicLink: string;
  sending: string;
  magicLinkSent: string;
  magicLinkSentDetail: string;
  authError: string;
  signOut: string;

  // Feed
  loading: string;
  emptyFeed: string;
  emptyFeedDetail: string;
  reveal: string;
  yourGuess: string;
  submitGuess: string;
  numberPlaceholder: string;
  source: string;
  correct: string;
  notQuite: string;
  theAnswerWas: string;
  voteUseful: string;
  voteInspiring: string;
  voted: string;
  swipeHint: string;
  caughtUp: string;
  caughtUpDetail: string;

  // Streak
  streak: string;
  streakDays: string;

  // Topics
  topics: Record<string, string>;
};

export const dictionaries: Record<Locale, Dictionary> = {
  ary: {
    appName: "Fikra",
    tagline: "Fikra kul nhar. Tʿallem b chwiya b chwiya.",

    signInTitle: "Mer7ba f Fikra",
    signInSubtitle: "Dkhel l email dyalek o ghadi nsiftolek link bach tdkhol.",
    emailLabel: "Email",
    emailPlaceholder: "smiya@email.com",
    sendMagicLink: "Sift liya l link",
    sending: "Kansiftou...",
    magicLinkSent: "Cheft l email dyalek!",
    magicLinkSentDetail: "Sift lik wa7d l link. Klik 3lih bach tkmel d duxul.",
    authError: "Kayn chi mochkil. 3awd 7awel 3afak.",
    signOut: "Khrouj",

    loading: "Kayt7emmel...",
    emptyFeed: "Ma kayn ta chi fikra daba",
    emptyFeedDetail: "3awd men be3d, ghadi nzidou fikrat jdad.",
    reveal: "Kchef",
    yourGuess: "Chno tkhemmenti?",
    submitGuess: "Sjjel l guess",
    numberPlaceholder: "Dkhel raqm",
    source: "Mصدر",
    correct: "S7i7! Brafo 🎉",
    notQuite: "Machi b zzbt, walakin mzyan li 7awelti!",
    theAnswerWas: "Jjawab kan",
    voteUseful: "Mufid",
    voteInspiring: "Kayhemmes",
    voted: "Tsejjel",
    swipeHint: "Gليs l fou9 bach tchouf li men be3d",
    caughtUp: "Safi, chefti kolchi!",
    caughtUpDetail: "Rje3 ghedda l chi fikrat jdad.",

    streak: "Streak",
    streakDays: "yam",

    topics: {
      business: "Biznes",
      life: "7ayat",
      values: "Qiyam",
      science: "3ilm",
    },
  },

  ar: {
    appName: "فِكرة",
    tagline: "فكرة كل يوم. تعلّم خطوة بخطوة.",

    signInTitle: "مرحبًا بك في فِكرة",
    signInSubtitle: "أدخل بريدك الإلكتروني وسنرسل لك رابط دخول.",
    emailLabel: "البريد الإلكتروني",
    emailPlaceholder: "name@email.com",
    sendMagicLink: "أرسل رابط الدخول",
    sending: "جارٍ الإرسال...",
    magicLinkSent: "تحقّق من بريدك!",
    magicLinkSentDetail: "أرسلنا لك رابطًا. اضغط عليه لإكمال تسجيل الدخول.",
    authError: "حدث خطأ. حاول مرة أخرى.",
    signOut: "خروج",

    loading: "جارٍ التحميل...",
    emptyFeed: "لا توجد أفكار بعد",
    emptyFeedDetail: "عُد لاحقًا، سنضيف أفكارًا جديدة.",
    reveal: "اكشف",
    yourGuess: "ما تخمينك؟",
    submitGuess: "سجّل التخمين",
    numberPlaceholder: "أدخل رقمًا",
    source: "المصدر",
    correct: "صحيح! أحسنت 🎉",
    notQuite: "ليس تمامًا، لكن محاولة جيدة!",
    theAnswerWas: "الجواب كان",
    voteUseful: "مفيد",
    voteInspiring: "ملهِم",
    voted: "تم التسجيل",
    swipeHint: "اسحب للأعلى لرؤية التالي",
    caughtUp: "انتهيت من كل الأفكار!",
    caughtUpDetail: "عُد غدًا لأفكار جديدة.",

    streak: "سلسلة",
    streakDays: "يوم",

    topics: {
      business: "أعمال",
      life: "حياة",
      values: "قيم",
      science: "علم",
    },
  },

  fr: {
    appName: "Fikra",
    tagline: "Une idée par jour. Apprenez pas à pas.",

    signInTitle: "Bienvenue sur Fikra",
    signInSubtitle: "Entrez votre e-mail et nous vous enverrons un lien de connexion.",
    emailLabel: "E-mail",
    emailPlaceholder: "nom@email.com",
    sendMagicLink: "Envoyer le lien",
    sending: "Envoi...",
    magicLinkSent: "Vérifiez votre e-mail !",
    magicLinkSentDetail: "Nous vous avons envoyé un lien. Cliquez dessus pour vous connecter.",
    authError: "Une erreur est survenue. Réessayez.",
    signOut: "Déconnexion",

    loading: "Chargement...",
    emptyFeed: "Aucune idée pour le moment",
    emptyFeedDetail: "Revenez plus tard, nous ajouterons de nouvelles idées.",
    reveal: "Révéler",
    yourGuess: "Votre estimation ?",
    submitGuess: "Valider",
    numberPlaceholder: "Entrez un nombre",
    source: "Source",
    correct: "Correct ! Bravo 🎉",
    notQuite: "Pas tout à fait, mais bien essayé !",
    theAnswerWas: "La réponse était",
    voteUseful: "Utile",
    voteInspiring: "Inspirant",
    voted: "Enregistré",
    swipeHint: "Glissez vers le haut pour la suivante",
    caughtUp: "Vous avez tout vu !",
    caughtUpDetail: "Revenez demain pour de nouvelles idées.",

    streak: "Série",
    streakDays: "jours",

    topics: {
      business: "Business",
      life: "Vie",
      values: "Valeurs",
      science: "Science",
    },
  },

  en: {
    appName: "Fikra",
    tagline: "One idea a day. Learn bit by bit.",

    signInTitle: "Welcome to Fikra",
    signInSubtitle: "Enter your email and we'll send you a sign-in link.",
    emailLabel: "Email",
    emailPlaceholder: "name@email.com",
    sendMagicLink: "Send me the link",
    sending: "Sending...",
    magicLinkSent: "Check your email!",
    magicLinkSentDetail: "We sent you a link. Click it to finish signing in.",
    authError: "Something went wrong. Please try again.",
    signOut: "Sign out",

    loading: "Loading...",
    emptyFeed: "No ideas yet",
    emptyFeedDetail: "Check back later, we'll add new ideas.",
    reveal: "Reveal",
    yourGuess: "Your guess?",
    submitGuess: "Submit guess",
    numberPlaceholder: "Enter a number",
    source: "Source",
    correct: "Correct! Nice 🎉",
    notQuite: "Not quite, but good try!",
    theAnswerWas: "The answer was",
    voteUseful: "Useful",
    voteInspiring: "Inspiring",
    voted: "Logged",
    swipeHint: "Swipe up for the next one",
    caughtUp: "You're all caught up!",
    caughtUpDetail: "Come back tomorrow for new ideas.",

    streak: "Streak",
    streakDays: "days",

    topics: {
      business: "Business",
      life: "Life",
      values: "Values",
      science: "Science",
    },
  },
};

export function getDictionary(locale: Locale): Dictionary {
  return dictionaries[locale];
}
