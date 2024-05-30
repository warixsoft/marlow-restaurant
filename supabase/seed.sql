insert into public.menu_items (name, section, description, price_cents) values
  ('Olives + almonds', 'Snacks', 'Citrus, rosemary', 900),
  ('Burrata', 'Snacks', 'Peaches when we have them', 1600),
  ('Little gem', 'Plates', 'Anchovy dressing', 1400),
  ('Cavatelli', 'Plates', 'Lamb sugo', 2400),
  ('Half chicken', 'Plates', 'Jus, bread', 2800),
  ('Hake', 'Plates', 'Brown butter, capers', 3200),
  ('Olive oil cake', 'Puddings', 'Creme fraiche', 1200),
  ('Affogato', 'Puddings', null, 800);

insert into auth.users (
  instance_id, id, aud, role, email, encrypted_password, email_confirmed_at,
  raw_app_meta_data, raw_user_meta_data, created_at, updated_at, confirmation_token, recovery_token
) values
(
  '00000000-0000-0000-0000-000000000000',
  '55555555-5555-4555-8555-555555555555',
  'authenticated', 'authenticated', 'jules@marlow.test',
  crypt('marlow-demo-jules', gen_salt('bf')),
  '2024-05-14 18:00:00+00',
  '{"provider":"email","providers":["email"]}',
  '{"full_name":"Jules Adeyemi"}',
  '2024-05-14 18:00:00+00', '2024-05-14 18:00:00+00', '', ''
),
(
  '00000000-0000-0000-0000-000000000000',
  '66666666-6666-4666-8666-666666666666',
  'authenticated', 'authenticated', 'piotr@marlow.test',
  crypt('marlow-demo-piotr', gen_salt('bf')),
  '2024-05-14 18:02:00+00',
  '{"provider":"email","providers":["email"]}',
  '{"full_name":"Piotr Hale","role":"staff"}',
  '2024-05-14 18:02:00+00', '2024-05-14 18:02:00+00', '', ''
)
on conflict (id) do nothing;
