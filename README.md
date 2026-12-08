# Vista Daily Manager Check

Bilingual (EN/ES) daily check for the morning and afternoon shift managers, built from the Quality & Food Safety store audit.

- Pick store, date and shift (Morning / Afternoon).
- See the last shift's handoff and tap **Mark received** with your name.
- Grade each audit question 1–5 or N/A (1–2 needs an observation), log temperatures, add photos per section, write the handoff, submit.
- Morning: 29 audit questions in 7 sections. Afternoon: 31 questions in 7 sections. Wording comes from the Quality & Food Safety audit, with the audit's question numbers.
- **History** shows every shift per store with its shift grade, items needing action and who received the handoff.

Data is stored in the `daily_checks` table of the vista-hiring Supabase project (`supabase-setup.sql`). Submitted shifts can only be changed in the Supabase dashboard.
