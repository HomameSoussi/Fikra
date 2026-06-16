import type { Config } from "tailwindcss";

const config: Config = {
  content: [
    "./src/app/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/components/**/*.{js,ts,jsx,tsx,mdx}",
  ],
  theme: {
    extend: {
      colors: {
        // Fikra brand palette — warm, energetic, Maghreb-inspired
        sand: "#F5EFE6",
        ink: "#1A1A2E",
        flame: "#FF6B35",
        violet: "#6C5CE7",
        teal: "#00B894",
      },
      fontFamily: {
        sans: ["var(--font-sans)", "system-ui", "sans-serif"],
      },
      keyframes: {
        "reveal-in": {
          "0%": { opacity: "0", transform: "translateY(12px)" },
          "100%": { opacity: "1", transform: "translateY(0)" },
        },
        "pop": {
          "0%": { transform: "scale(0.9)" },
          "60%": { transform: "scale(1.08)" },
          "100%": { transform: "scale(1)" },
        },
      },
      animation: {
        "reveal-in": "reveal-in 0.5s ease-out forwards",
        "pop": "pop 0.3s ease-out",
      },
    },
  },
  plugins: [],
};

export default config;
