import { redirect } from "next/navigation";
import { format, parseISO } from "date-fns";
import { createClient } from "@/lib/supabase/server";

export default async function FloorPage() {
  const supabase = createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();
  const { data: me } = await supabase.from("profiles").select("role").eq("id", user!.id).single();
  if (me?.role !== "staff") redirect("/home");
  const { data: rows } = await supabase
    .from("reservations")
    .select("*")
    .eq("status", "booked")
    .order("reserved_for");

  return (
    <div className="mx-auto max-w-2xl">
      <h1 className="font-serif text-4xl">Floor</h1>
      <table className="mt-8 w-full bg-white text-left text-sm">
        <thead className="text-xs uppercase tracking-wider text-marlow-ink/50">
          <tr>
            <th className="px-4 py-3">When</th>
            <th className="px-4 py-3">Party</th>
            <th className="px-4 py-3">Notes</th>
          </tr>
        </thead>
        <tbody>
          {(rows || []).map((r) => (
            <tr key={r.id} className="border-t border-marlow-wine/10">
              <td className="px-4 py-3">{format(parseISO(r.reserved_for), "EEE HH:mm")}</td>
              <td className="px-4 py-3">{r.party_size}</td>
              <td className="px-4 py-3 text-marlow-ink/60">{r.notes || "—"}</td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}
