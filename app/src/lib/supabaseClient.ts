// @ts-nocheck
import { createClient } from "@supabase/supabase-js";

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL;
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY;

// True only when both environment variables are present. The portfolio
// uses this to show the "unable to connect" screen instead of rendering
// placeholder content when the backend is not configured.
export const SUPABASE_CONFIGURED = Boolean(supabaseUrl && supabaseAnonKey);

if (!SUPABASE_CONFIGURED) {
  // Surfaces a clear error in the console/build instead of a silent
  // failure if someone forgets to set the env vars in Vercel.
  console.error(
    "Missing Supabase environment variables. Set VITE_SUPABASE_URL and " +
    "VITE_SUPABASE_ANON_KEY in your .env file (local) or in Vercel " +
    "Project Settings → Environment Variables (deployed)."
  );
}

// Fall back to valid-looking placeholders so createClient() never throws.
// Requests made with these will fail normally, which the UI handles by
// showing the retry screen.
export const supabase = createClient(
  supabaseUrl || "https://placeholder.supabase.co",
  supabaseAnonKey || "placeholder-anon-key"
);

export const SUPABASE_URL = supabaseUrl || "";

// Name of the public Supabase Storage bucket used for uploaded game images.
export const GAME_IMAGES_BUCKET = "game-images";
