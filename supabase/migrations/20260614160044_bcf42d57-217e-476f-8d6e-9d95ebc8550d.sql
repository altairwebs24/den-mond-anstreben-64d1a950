DROP POLICY IF EXISTS "Published products are public" ON public.products;
DROP POLICY IF EXISTS "Admins create products" ON public.products;
DROP POLICY IF EXISTS "Admins edit products" ON public.products;
DROP POLICY IF EXISTS "Admins delete products" ON public.products;

CREATE POLICY "Published products are public"
ON public.products FOR SELECT TO anon
USING (published = true);

CREATE POLICY "Signed in users view all products"
ON public.products FOR SELECT TO authenticated
USING (true);

CREATE POLICY "Signed in users create products"
ON public.products FOR INSERT TO authenticated
WITH CHECK (true);

CREATE POLICY "Signed in users edit products"
ON public.products FOR UPDATE TO authenticated
USING (true) WITH CHECK (true);

CREATE POLICY "Signed in users delete products"
ON public.products FOR DELETE TO authenticated
USING (true);

DROP POLICY IF EXISTS "Published collections are public" ON public.collections;
DROP POLICY IF EXISTS "Admins create collections" ON public.collections;
DROP POLICY IF EXISTS "Admins edit collections" ON public.collections;
DROP POLICY IF EXISTS "Admins delete collections" ON public.collections;

CREATE POLICY "Published collections are public"
ON public.collections FOR SELECT TO anon
USING (published = true);

CREATE POLICY "Signed in users view all collections"
ON public.collections FOR SELECT TO authenticated
USING (true);

CREATE POLICY "Signed in users create collections"
ON public.collections FOR INSERT TO authenticated
WITH CHECK (true);

CREATE POLICY "Signed in users edit collections"
ON public.collections FOR UPDATE TO authenticated
USING (true) WITH CHECK (true);

CREATE POLICY "Signed in users delete collections"
ON public.collections FOR DELETE TO authenticated
USING (true);

DROP POLICY IF EXISTS "Admins upload product images" ON storage.objects;
DROP POLICY IF EXISTS "Admins view product images" ON storage.objects;
DROP POLICY IF EXISTS "Admins update product images" ON storage.objects;
DROP POLICY IF EXISTS "Admins delete product images" ON storage.objects;

CREATE POLICY "Signed in users upload product images"
ON storage.objects FOR INSERT TO authenticated
WITH CHECK (bucket_id = 'product-images');

CREATE POLICY "Signed in users view product images"
ON storage.objects FOR SELECT TO authenticated
USING (bucket_id = 'product-images');

CREATE POLICY "Signed in users update product images"
ON storage.objects FOR UPDATE TO authenticated
USING (bucket_id = 'product-images')
WITH CHECK (bucket_id = 'product-images');

CREATE POLICY "Signed in users delete product images"
ON storage.objects FOR DELETE TO authenticated
USING (bucket_id = 'product-images');