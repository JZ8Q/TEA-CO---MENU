# Tea & co setup
1. Create a project at supabase.com. In SQL Editor, run setup.sql once.
2. Authentication settings: turn OFF "Allow new users to sign up".
3. Authentication > Users > Add user: enter the admin email and a long, unique password (tick auto-confirm).
4. In SQL Editor, make that user an admin (change the email):
   insert into public.admins select id from auth.users where email='you@example.com';
5. Put the project URL and anon/publishable key in config.js.
6. Upload this folder to Vercel. The menu is at /, staff login at /admin.html.

## Check before going live
- Logged out, the menu loads but nothing can be changed.
- A user not in the admins table is rejected.
- Add, edit and delete an item, then refresh the menu.
- Turn on two-factor login for your Supabase, Vercel and GitHub accounts.
