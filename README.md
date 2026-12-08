# Vista Daily Manager Check

Bilingual (EN/ES) daily check for the morning and afternoon shift managers, built from the Quality & Food Safety store audit.

- Pick store, date and shift (Morning / Afternoon).
- See the last shift's handoff and tap **Mark received** with your name.
- Answer each item OK / Fix / N/A (Fix needs a note), log temperatures, write the handoff, submit.
- **History** shows every shift per store, with % OK, Fix count and who received the handoff.

Data is stored in the `daily_checks` table of the vista-hiring Supabase project (`supabase-setup.sql`). Submitted shifts can only be changed in the Supabase dashboard.
