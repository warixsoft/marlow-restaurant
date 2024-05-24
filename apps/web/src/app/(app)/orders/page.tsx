import { format, parseISO } from "date-fns";
import { createClient } from "@/lib/supabase/server";

export default async function OrdersPage() {
  const supabase = createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();
  const { data: orders } = await supabase
    .from("orders")
    .select("*")
    .eq("user_id", user!.id)
    .order("created_at", { ascending: false })
    .limit(20);

  return (
    <div className="mx-auto max-w-xl">
      <h1 className="font-serif text-4xl">Orders</h1>
      <ul className="mt-8 space-y-3">
        {(orders || []).length === 0 ? (
          <li className="text-sm text-marlow-ink/50">Nothing on the pass. Add a plate from the menu.</li>
        ) : (
          (orders || []).map((o) => (
            <li key={o.id} className="flex justify-between rounded-2xl bg-white p-4 text-sm">
              <span>{format(parseISO(o.created_at), "d MMM HH:mm")}</span>
              <span className="capitalize text-marlow-wine">{o.status}</span>
            </li>
          ))
        )}
      </ul>
    </div>
  );
}
