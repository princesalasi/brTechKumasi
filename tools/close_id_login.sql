-- =====================================================================
-- One-off fix (18 Dec 2026): close the old "log in by user number" function to the website.
-- The app logs in by typed name (login_name), which still works: it calls login inside the database.
-- setup.sql has the same line, so running setup.sql again keeps it closed.
-- =====================================================================
revoke execute on function public.login(int, text) from public, anon, authenticated;

select 'Login by user number closed' as result;
