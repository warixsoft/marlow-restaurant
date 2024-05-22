"use client";

import { useState } from "react";
import { placeOrder } from "../actions";

export function OrderButton({ itemId }: { itemId: string }) {
  const [msg, setMsg] = useState<string | null>(null);
  async function add() {
    const result = await placeOrder(itemId);
    setMsg(result.error || "In the kitchen");
  }
  return (
    <div>
      <button type="button" onClick={add} className="text-xs text-marlow-wine underline">
        Add
      </button>
      {msg ? <p className="text-[10px] text-marlow-ink/50">{msg}</p> : null}
    </div>
  );
}
