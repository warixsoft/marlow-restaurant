import type { Metadata } from "next";
import { Karla, Libre_Baskerville } from "next/font/google";
import "./globals.css";

const sans = Karla({ subsets: ["latin"], variable: "--font-sans" });
const serif = Libre_Baskerville({
  subsets: ["latin"],
  weight: ["400", "700"],
  variable: "--font-serif",
});

export const metadata: Metadata = {
  title: "Marlow",
  description: "A small dining room. Book a table, order from the list.",
};

export default function RootLayout({
  children,
}: Readonly<{ children: React.ReactNode }>) {
  return (
    <html lang="en">
      <body className={`${sans.variable} ${serif.variable} font-sans antialiased`}>
        {children}
      </body>
    </html>
  );
}
