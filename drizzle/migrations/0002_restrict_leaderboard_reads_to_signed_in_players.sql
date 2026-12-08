REVOKE SELECT ON public.hack_leaderboard FROM anon, public;
GRANT SELECT ON public.hack_leaderboard TO authenticated;
DROP POLICY IF EXISTS "Leaderboard is viewable by everyone" ON public.hack_leaderboard;
CREATE POLICY "Signed-in players can view leaderboard"
  ON public.hack_leaderboard
  FOR SELECT
  TO authenticated
  USING (auth.uid() IS NOT NULL);