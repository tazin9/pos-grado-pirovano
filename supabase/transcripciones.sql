-- Aplicado en Supabase el 30/11/2026 (migración "transcripciones_y_material").
-- El TEXTO de las transcripciones vive solo en la base de datos, nunca en este repo (es público).
--
-- transcripciones: una fila por video (clase, parte), con el texto completo con marcas [m:ss].
--   Leen: solo cuentas con sesión iniciada (no anónimas). anon no tiene permiso sobre la tabla.
--   Crean/editan/borran: solo es_admin().
-- Bucket de Storage "material" (privado): PDFs/PPTs, una carpeta por clase ("01/archivo.pdf").
--   Leen: solo cuentas con sesión iniciada. Suben/editan/borran: solo es_admin().
create table public.transcripciones (
  id bigint generated always as identity primary key,
  clase integer not null check (clase between 1 and 99),
  parte integer not null default 1 check (parte between 1 and 9),
  titulo text not null check (char_length(titulo) between 1 and 140),
  youtube_id text check (youtube_id ~ '^[A-Za-z0-9_-]{11}$'),
  texto text not null check (char_length(texto) between 1 and 300000),
  fuente text not null default 'Subtítulos automáticos de YouTube (sin corregir)',
  creado_en timestamptz not null default now(),
  actualizado_en timestamptz not null default now(),
  unique (clase, parte)
);
-- (Políticas RLS y del bucket: ver la migración en el proyecto de Supabase.)
