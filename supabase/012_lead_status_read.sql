-- Adds the 'read' status (נקראה) to leads. Existing rows are unchanged.
do $$
declare c text;
begin
  for c in select conname from pg_constraint
           where conrelid = 'public.leads'::regclass and contype = 'c'
             and pg_get_constraintdef(oid) ilike '%status%' loop
    execute format('alter table public.leads drop constraint %I', c);
  end loop;
end $$;

alter table public.leads
  add constraint leads_status_check check (status in ('new','read','in_progress','closed'));
