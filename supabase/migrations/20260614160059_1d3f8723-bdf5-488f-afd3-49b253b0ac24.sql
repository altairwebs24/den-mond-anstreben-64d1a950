DROP POLICY IF EXISTS "Signed in users create products" ON public.products;
DROP POLICY IF EXISTS "Signed in users edit products" ON public.products;
DROP POLICY IF EXISTS "Signed in users delete products" ON public.products;

CREATE POLICY "Signed in users create products"
ON public.products FOR INSERT TO authenticated
WITH CHECK (auth.uid() IS NOT NULL);

CREATE POLICY "Signed in users edit products"
ON public.products FOR UPDATE TO authenticated
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

CREATE POLICY "Signed in users delete products"
ON public.products FOR DELETE TO authenticated
USING (auth.uid() IS NOT NULL);

DROP POLICY IF EXISTS "Signed in users create collections" ON public.collections;
DROP POLICY IF EXISTS "Signed in users edit collections" ON public.collections;
DROP POLICY IF EXISTS "Signed in users delete collections" ON public.collections;

CREATE POLICY "Signed in users create collections"
ON public.collections FOR INSERT TO authenticated
WITH CHECK (auth.uid() IS NOT NULL);

CREATE POLICY "Signed in users edit collections"
ON public.collections FOR UPDATE TO authenticated
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

CREATE POLICY "Signed in users delete collections"
ON public.collections FOR DELETE TO authenticated
USING (auth.uid() IS NOT NULL);