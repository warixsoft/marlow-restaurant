# Marlow

Forty-cover dining room in Hackney. Guests book a table and send plates to the kitchen from their phone. Floor staff see the book. Kitchen bumps tickets.

![Landing](docs/landing.png)

The list:

![Menu](docs/menu.png)

Not a POS. Card payments are still the terminal by the door. Stripe is on the wishlist.

## Run

```
cp .env.example apps/web/.env.local
cd apps/web && npm install && npm run dev
```

```
cd apps/mobile
flutter pub get
flutter run --dart-define=SUPABASE_URL=... --dart-define=SUPABASE_ANON_KEY=...
```

SQL is in `supabase/migrations/`. `seed.sql` loads Jules (guest) and Piotr (staff) plus a short menu.

- `jules@marlow.test` / `marlow-demo-jules`
- `piotr@marlow.test` / `marlow-demo-piotr`
