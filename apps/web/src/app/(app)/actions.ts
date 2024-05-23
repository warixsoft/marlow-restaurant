"use server";

import { revalidatePath } from "next/cache";
import { createClient } from "@/lib/supabase/server";

export async function makeReservation(formData: FormData) {
  const supabase = createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();
  if (!user) return;
  const party = Number(formData.get("party") || 2);
  const when = String(formData.get("when") || "");
  const notes = String(formData.get("notes") || "").trim() || null;
  if (!when) return;
  await supabase.from("reservations").insert({
    user_id: user.id,
    party_size: party,
    reserved_for: new Date(when).toISOString(),
    notes,
  });
  revalidatePath("/reserve");
  revalidatePath("/home");
}

export async function placeOrder(itemId: string) {
  const supabase = createClient();
  const { error } = await supabase.rpc("place_order", {
    item_ids: [itemId],
    qtys: [1],
  });
  if (error) return { error: error.message };
  revalidatePath("/orders");
  revalidatePath("/kitchen");
  return { ok: true };
}

export async function bumpOrder(id: string, status: string) {
  const supabase = createClient();
  await supabase.from("orders").update({ status }).eq("id", id);
  revalidatePath("/kitchen");
  revalidatePath("/orders");
}

export async function signOut() {
  const supabase = createClient();
  await supabase.auth.signOut();
}
