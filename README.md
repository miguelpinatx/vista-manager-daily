# Vista Daily Walkthrough

Bilingual (EN/ES) manager-to-manager walkthrough for the morning and afternoon shifts.

**Each shift**
1. Pick store, date and shift. Read the last shift's handoff and tap **Mark received**.
2. Walk each department (Front End, Grocery, Produce, Meat, Hot Deli, Cold Deli & Salads, Bakery, Cakes, Tortilleria, Dairy & Frozen, Store-wide). Mark each check **Done / Issue / N/A**: hygiene, cleanliness, attendance, phone use, customer service, production or stock, labels and dates, waste, temperatures. Issues need an observation. Add **Needs, Improvement task, Issues, Wins** and photos. Skip departments a store doesn't have.
3. Log **vendor notes** (merchandising, waste, requests, conversations), **orders & receiving** (AFI, DSD vendors, Commissary, supplies) and **waste** (department, item, qty, reason, recommendation, tag removed, notes).
4. Write the handoff and submit.

**Reports**
- **History**: every shift by store with % completed, issues and who received it.
- **Waste report**: by store, department and dates, with copy-for-department and CSV download.

Data: `daily_checks` table in the vista-hiring Supabase project (`supabase-setup.sql`); photos in the `audit-photos` bucket under `walk/`.
