-- Run once in Supabase > SQL Editor.
-- Each account owns one private notebook document.
CREATE TABLE IF NOT EXISTS public.notebooks (
  user_id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  data JSONB NOT NULL DEFAULT '{"topics":[],"problems":[]}'::jsonb,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

ALTER TABLE public.notebooks ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can read own notebook" ON public.notebooks
  FOR SELECT TO authenticated
  USING ((SELECT auth.uid()) = user_id);

CREATE POLICY "Users can create own notebook" ON public.notebooks
  FOR INSERT TO authenticated
  WITH CHECK ((SELECT auth.uid()) = user_id);

CREATE POLICY "Users can update own notebook" ON public.notebooks
  FOR UPDATE TO authenticated
  USING ((SELECT auth.uid()) = user_id)
  WITH CHECK ((SELECT auth.uid()) = user_id);

CREATE POLICY "Users can delete own notebook" ON public.notebooks
  FOR DELETE TO authenticated
  USING ((SELECT auth.uid()) = user_id);

-- V9 is a starter implementation storing files as embedded data in JSON.
-- For production-scale uploads, migrate attachments to private Supabase Storage.
