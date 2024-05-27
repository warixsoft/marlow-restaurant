import { redirect } from "next/navigation";
import { format, parseISO } from "date-fns";
import { bumpOrder } from "../actions";
import { Button } from "@/components/ui/button";
import { createClient } from "@/lib/supabase/server";

export default async function KitchenPage() {
  const supabase = createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();
  const { data: me } = await supabase.from("profiles").select("role").eq("id", user!.id).single();
  if (me?.role !== "staff") redirect("/home");
  const { data: orders } = await supabase
    .from("orders")
    .select("*")
    .in("status", ["placed", "kitchen", "ready"])
    .order("created_at");

  return (
    <div className="mx-auto max-w-2xl">
      <h1 className="font-serif text-4xl">Kitchen</h1>
      <ul className="mt-8 space-y-3">
        {(orders || []).map((o) => (
          <li key={o.id} className="flex items-center justify-between rounded-2xl bg-white p-4">
            <div>
              <p className="text-sm">{format(parseISO(o.created_at), "HH:mm")}</p>
              <p className="capitalize text-marlow-wine">{o.status}</p>
            </div>
            <form
              action={async () => {
                "use server";
                const next = o.status === "placed" ? "kitchen" : o.status === "kitchen" ? "ready" : "done";
                await bumpOrder(o.id, next);
              }}
            >
              <Button type="submit" size="sm" variant="sage">
                Bump
              </Button>
            </form>
          </li>
        ))}
      </ul>
    </div>
  );
}
