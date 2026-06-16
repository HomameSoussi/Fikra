import type { Metadata, Viewport } from "next";
import "./globals.css";
import { LocaleProvider } from "@/i18n/LocaleProvider";

export const metadata: Metadata = {
  title: "Fikra — microlearning feed",
  description:
    "Fikra: a Darija-first, gamified feed of bite-sized idea cards. Guess, reveal, learn — one idea at a time.",
};

export const viewport: Viewport = {
  themeColor: "#1A1A2E",
  width: "device-width",
  initialScale: 1,
  maximumScale: 1,
  userScalable: false,
};

export default function RootLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  // Default lang/dir = Darija (ltr). LocaleProvider updates these on the client.
  return (
    <html lang="ary" dir="ltr">
      <body>
        <LocaleProvider>{children}</LocaleProvider>
      </body>
    </html>
  );
}
