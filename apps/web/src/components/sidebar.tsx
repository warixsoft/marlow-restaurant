"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { cn } from "@/lib/utils";

export function Sidebar({ staff }: { staff: boolean }) {
  const pathname = usePathname();
  const items = [
    { href: "/home", label: "Tonight" },
    { href: "/menu", label: "Menu" },
    { href: "/reserve", label: "Reserve" },
    { href: "/orders", label: "Orders" },
    { href: "/settings", label: "Account" },
  ];
  return (
    <aside className="hidden w-52 shrink-0 border-r border-marlow-wine/10 px-4 py-8 md:flex md:flex-col">
      <Link href="/home" className="mb-10 font-serif text-2xl italic text-marlow-wine">
        Marlow
      </Link>
      <nav className="flex flex-col gap-2 text-sm">
        {items.map((item) => (
          <Link
            key={item.href}
            href={item.href}
            className={cn(pathname === item.href ? "text-marlow-wine" : "text-marlow-ink/60")}
          >
            {item.label}
          </Link>
        ))}
        {staff ? (
          <>
            <Link href="/kitchen" className={cn("mt-6", pathname === "/kitchen" ? "text-marlow-wine" : "text-marlow-ink/60")}>
              Kitchen
            </Link>
            <Link href="/floor" className={cn(pathname === "/floor" ? "text-marlow-wine" : "text-marlow-ink/60")}>
              Floor
            </Link>
          </>
        ) : null}
      </nav>
    </aside>
  );
}
