export type Reward = {
  id: number,
  name: string,
  description: string,
  points_required: number,
  image_url: string | null,
  created_at: string,
  updated_at: string,
}

export type User = {
  id: number,
  email: string,
  password_digest: string,
  points_balance: number,
  created_at: string,
  updated_at: string,
}