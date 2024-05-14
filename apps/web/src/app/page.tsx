import Link from "next/link";

export default function LandingPage() {
  return (
    <main className="min-h-screen bg-marlow-cream">
      <header className="flex items-center justify-between px-6 py-8">
        <span className="font-serif text-2xl italic text-marlow-wine">Marlow</span>
        <Link href="/login" className="text-sm text-marlow-wine">
          Account
        </Link>
      </header>
      <section className="mx-auto max-w-2xl px-6 pb-24 pt-10 text-center">
        <p className="text-xs tracking-[0.25em] uppercase text-marlow-sage">Dinner · Wed–Sat</p>
        <h1 className="mt-4 font-serif text-5xl leading-tight text-marlow-ink md:text-6xl">
          Forty covers. A short list. Come hungry.
        </h1>
        <p className="mx-auto mt-6 max-w-md text-marlow-ink/70">
          We used to take bookings in a notebook. This is the notebook, with
          fewer crossed-out names.
        </p>
        <div className="mt-10 flex justify-center gap-4">
          <Link href="/signup" className="rounded-full bg-marlow-wine px-6 py-2.5 text-sm text-marlow-cream">
            Book a table
          </Link>
          <Link href="/login" className="rounded-full border border-marlow-wine/30 px-6 py-2.5 text-sm">
            Staff
          </Link>
        </div>
      </section>
    </main>
  );
}
