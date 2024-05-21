import { format, parseISO } from "date-fns";
import { createClient } from "@/lib/supabase/server";

export default async function HomePage() {
  const supabase = createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();
  const { data: reservations } = await supabase
    .from("reservations")
    .select("*")
    .eq("user_id", user!.id)
    .eq("status", "booked")
    .order("reserved_for")
    .limit(5);

  return (
    <div className="mx-auto max-w-xl">
      <h1 className="font-serif text-4xl">Tonight</h1>
      <p className="mt-2 text-sm text-marlow-ink/60">Your next sitting, if you have one.</p>
      <ul className="mt-8 space-y-3">
        {(reservations || []).length === 0 ? (
          <li className="text-sm text-marlow-ink/50">Nothing booked. The reserve page is the one with the clock.</li>
        ) : (
          (reservations || []).map((r) => (
            <li key={r.id} className="rounded-2xl bg-white p-5">
              <p className="font-serif text-xl">
                {format(parseISO(r.reserved_for), "EEE d MMM, HH:mm")}
              </p>
              <p className="text-sm text-marlow-ink/60">Party of {r.party_size}</p>
            </li>
          ))
        )}
      </ul>
    </div>
  );
}
