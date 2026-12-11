-- AGRINOVA : correctif administrateur Academy
-- À exécuter une seule fois dans Supabase > SQL Editor.
-- Le rôle admin ne dépend plus du statut d’adhésion investisseur.
CREATE OR REPLACE FUNCTION public.is_training_admin()
RETURNS boolean
LANGUAGE sql STABLE SECURITY DEFINER SET search_path=public AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.profiles p
    WHERE p.id = auth.uid() AND lower(trim(p.role)) = 'admin'
  );
$$;
GRANT EXECUTE ON FUNCTION public.is_training_admin() TO authenticated;
