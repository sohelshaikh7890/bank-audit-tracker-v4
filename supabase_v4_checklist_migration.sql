-- Run this once in Supabase SQL Editor for the existing V4 project.
-- This changes only audit_v4_checkpoints; it does not touch V3 or other tables.
alter table public.audit_v4_checkpoints
  add column if not exists audit_remarks text not null default '',
  add column if not exists sample_size text not null default 'Not specified in source',
  add column if not exists frequency text not null default 'Not specified in source';

alter table public.audit_v4_checkpoints
  drop constraint if exists audit_v4_checkpoints_process_check;
alter table public.audit_v4_checkpoints
  add constraint audit_v4_checkpoints_process_check
  check (process in ('Disbursement','Collection','Other Checks'));
