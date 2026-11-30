# 🐜 Semana de Enfoque (Web App con Autenticación Real en Supabase)

Aplicación web móvil para la organización personal semanal, mapa de áreas vitales, backlog dinámico sin pérdidas, cajón de metas en la nube y muro de logros mensual.

Totalmente desvinculada de datos predefinidos: **cuenta con autenticación real de usuarios (Email + Contraseña) y almacenamiento en la nube en base de datos PostgreSQL (Supabase)**.

---

## ⚡ Conectar con Supabase en 2 Minutos

### 1. Crear proyecto gratuito en Supabase
1. Entra en [supabase.com](https://supabase.com) e inicia sesión con tu cuenta de GitHub.
2. Haz clic en **"New project"**.
3. Ponle un nombre (por ejemplo: `enfoque-app`), elige una contraseña para la base de datos y selecciona la región más cercana (ej: `Central EU (Frankfurt)`).
4. Pulsa **"Create new project"**.

### 2. Crear la tabla en el Editor SQL de Supabase
1. En el menú de la izquierda de Supabase, entra en **"SQL Editor"** y haz clic en **"New query"**.
2. Copia y pega este script SQL y pulsa **"Run"**:

```sql
-- 1. Tabla de datos privados de cada usuario
create table if not exists user_data (
  id uuid primary key references auth.users(id) on delete cascade,
  email text,
  name text,
  emoji text,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- 2. Activar Seguridad a Nivel de Fila (RLS)
alter table user_data enable row level security;

-- 3. Políticas: cada usuario solo puede ver, insertar y modificar sus propios datos
create policy "Los usuarios ven sus propios datos"
  on user_data for select
  using (auth.uid() = id);

create policy "Los usuarios insertan sus propios datos"
  on user_data for insert
  with check (auth.uid() = id);

create policy "Los usuarios actualizan sus propios datos"
  on user_data for update
  using (auth.uid() = id);
```

### 3. Copiar las Claves de API
1. En Supabase, ve a **Project Settings** (el icono de engranaje abajo a la izquierda) ➔ **API**.
2. Copia:
   - **Project URL** (ej: `https://xyzcompany.supabase.co`)
   - **Project API Keys:** copia la clave llamada **`anon public`**.
3. Pégalas en `supabase-config.js` (o directamente en la app pulsando en *"⚙️ Configurar URL y Clave de Supabase"*).

---

## 🚀 Despliegue en Vercel
Al estar vinculado a GitHub, cada vez que hagas `git push`, Vercel actualizará la aplicación automáticamente:
```bash
git add .
git commit -m "feat: Autenticacion real con Supabase y limpieza de datos"
git push origin main
```
