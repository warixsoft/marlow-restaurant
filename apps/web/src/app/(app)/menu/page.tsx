import { createClient } from "@/lib/supabase/server";
import { formatCents } from "@/lib/money";
import { OrderButton } from "./order-button";

type Item = {
  id: string;
  name: string;
  section: string;
  description: string | null;
  price_cents: number;
};

export default async function MenuPage() {
  const supabase = createClient();
  const { data } = await supabase.from("menu_items").select("*").eq("available", true).order("section");
  const items = (data || []) as Item[];
  const sections = Array.from(new Set(items.map((i) => i.section)));

  return (
    <div className="mx-auto max-w-2xl">
      <h1 className="font-serif text-4xl">Menu</h1>
      {sections.map((section) => (
        <section key={section} className="mt-8">
          <h2 className="text-xs uppercase tracking-[0.2em] text-marlow-sage">{section}</h2>
          <ul className="mt-3 divide-y divide-marlow-wine/10">
            {items
              .filter((i) => i.section === section)
              .map((item) => (
                <li key={item.id} className="flex items-start justify-between gap-4 py-4">
                  <div>
                    <p className="font-medium">{item.name}</p>
                    {item.description ? (
                      <p className="text-sm text-marlow-ink/50">{item.description}</p>
                    ) : null}
                  </div>
                  <div className="text-right">
                    <p className="text-sm">{formatCents(item.price_cents)}</p>
                    <OrderButton itemId={item.id} />
                  </div>
                </li>
              ))}
          </ul>
        </section>
      ))}
    </div>
  );
}
