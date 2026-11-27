CREATE TABLE public.safety_coach_access_state (
  id text PRIMARY KEY CHECK (id = 'safety-coach'),
  public_error text NOT NULL,
  blocked_at timestamptz NOT NULL DEFAULT now()
);
GRANT ALL ON public.safety_coach_access_state TO service_role;
ALTER TABLE public.safety_coach_access_state ENABLE ROW LEVEL SECURITY;