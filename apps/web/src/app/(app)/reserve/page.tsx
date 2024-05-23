import { makeReservation } from "../actions";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";

export default function ReservePage() {
  return (
    <div className="mx-auto max-w-md">
      <h1 className="font-serif text-4xl">Reserve</h1>
      <p className="mt-2 text-sm text-marlow-ink/60">
        We sit forty. If the time is gone, the form will just say so.
      </p>
      <form action={makeReservation} className="mt-8 space-y-4">
        <label className="block text-sm">
          Party
          <Input name="party" type="number" min={1} max={12} defaultValue={2} className="mt-1" />
        </label>
        <label className="block text-sm">
          When
          <Input name="when" type="datetime-local" required className="mt-1" />
        </label>
        <label className="block text-sm">
          Notes
          <Input name="notes" placeholder="Allergies, window if you can" className="mt-1" />
        </label>
        <Button type="submit">Hold the table</Button>
      </form>
    </div>
  );
}
