export function Header({ name }: { name: string }) {
  return (
    <header className="flex items-center justify-between border-b border-marlow-wine/10 px-6 py-4">
      <p className="font-serif italic text-marlow-wine">{name}</p>
      <span className="text-xs text-marlow-ink/40">Hackney · 18:30–22:30</span>
    </header>
  );
}
