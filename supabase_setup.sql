-- Jalankan sekali di Supabase: SQL Editor > New query > Run
create table if not exists public.nib_verifikasi (
  nib        text primary key,
  kelurahan  text not null check (kelurahan in ('Margomulyo','Karangtengah')),
  status     text check (status in ('v','x')),   -- v = sesuai, x = tidak sesuai, null = belum
  catatan    text,
  pemeriksa  text,
  updated_at timestamptz default now()
);

alter table public.nib_verifikasi enable row level security;

-- halaman web (anon key) boleh membaca & mengisi hasil pemeriksaan
create policy "baca hasil"   on public.nib_verifikasi for select to anon using (true);
create policy "isi hasil"    on public.nib_verifikasi for insert to anon with check (true);
create policy "ubah hasil"   on public.nib_verifikasi for update to anon using (true) with check (true);
-- tidak ada policy DELETE: data tidak bisa dihapus dari web
