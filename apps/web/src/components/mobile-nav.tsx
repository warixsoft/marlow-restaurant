"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { cn } from "@/lib/utils";

const items = [
  { href: "/home", label: "Tonight" },
  { href: "/menu", label: "Menu" },
  { href: "/reserve", label: "Book" },
  { href: "/orders", label: "Order" },
];

export function MobileNav() {
  const pathname = usePathname();
  return (
    <nav className="fixed bottom-0 left-0 right-0 z-20 flex border-t border-marlow-wine/10 bg-marlow-cream md:hidden">
      {items.map((item) => (
        <Link
          key={item.href}
          href={item.href}
          className={cn(
            "flex-1 py-3 text-center text-xs",
            pathname === item.href ? "text-marlow-wine" : "text-marlow-ink/40"
          )}
        >
          {item.label}
        </Link>
      ))}
    </nav>
  );
}
