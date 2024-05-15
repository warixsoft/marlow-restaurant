export type Profile = {
  id: string;
  full_name: string;
  email: string | null;
  role: "member" | "staff";
};

export type GymClass = {
  id: string;
  title: string;
  coach: string;
  starts_at: string;
  duration_min: number;
  capacity: number;
  room: string;
};

export type Membership = {
  id: string;
  user_id: string;
  plan_id: string;
  status: string;
  started_at: string;
  plans?: { name: string; price_cents: number; interval: string };
};
