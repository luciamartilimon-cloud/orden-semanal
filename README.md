# 🌻 Enfoque Semanal & Logros (Web App)

Aplicación web móvil táctil inspirada en el mapa mental de Arantxa para la organización personal semanal, mapa de áreas vitales, backlog rodante sin pérdidas, cajón de metas en la nube y muro de logros mensual.

---

## 🌟 Características Principales

1. **Flujo de Registro e Inicio de Sesión Completo**:
   - Pestaña **Iniciar Sesión**: Selección visual de cuentas guardadas en el dispositivo con opción de PIN numérico de privacidad (o entrada libre).
   - Pestaña **Crear Cuenta (Registro)**: Nombre, selector de avatar emoji táctil (`🌻`, `🐜`, `🌱`, `☕`, `🎨`...), PIN opcional y elección de plantilla inicial (*Plantilla completa de Arantxa* con 22 tareas o *Lienzo Limpio*).
   - Cierre de sesión y protección de datos entre múltiples usuarios en el mismo dispositivo o navegador.

2. **Arrastre Continuo sin Fricción (*Rolling Backlog*)**:
   - Las tareas pendientes del bloque "Sin fecha" pasan fijas automáticamente de semana en semana.
   - Si una tarea se completa o se le asigna día, su estado se actualiza en todo el histórico y **nunca resucita duplicada**.

3. **Cajón de Objetivos "En la Nube ☁️" (Largo Plazo)**:
   - Formulario integrado directo para capturar metas e ideas a futuro sin agobios.
   - Botón directo "Bajar ⬇️" para incorporarlas con una animación y toast sutil a la semana activa.

4. **Tablero de Logros & Recap Mensual (🏆)**:
   - Navegación entre meses para ver todo lo conseguido.
   - Total de victorias y tasa de cumplimiento.
   - Gráfico de barras por áreas vitales.
   - Muro de logros con fecha de consecución.

5. **Icono Nativo de la Hormiga 🐜**:
   - Optimizado para iOS Safari (Compartir > *Añadir a pantalla de inicio*).

---

## 🚀 Cómo Subir a GitHub y Desplegar en Vercel (Paso a Paso)

### Paso 1: Subir a GitHub
Abre la terminal de tu Mac en esta carpeta:
```bash
cd "/Users/luciamarticobo/Library/Mobile Documents/com~apple~CloudDocs/luciamarticobo/Laboral🌱/Apps/Limón apps Xcode/ArantxaSemanaApp"

# 1. Iniciar Git
git init

# 2. Añadir todos los archivos y hacer el primer commit
git add .
git commit -m "feat: Enfoque Semanal v2 - Auth, Cuentas, Logros y Nube"

# 3. Renombrar rama a main
git branch -M main

# 4. Crear un repositorio en tu cuenta de GitHub (ejemplo: 'enfoque-semanal')
# y vincularlo:
git remote add origin https://github.com/TU_USUARIO/enfoque-semanal.git

# 5. Subir a GitHub
git push -u origin main
```

---

### Paso 2: Desplegar en Vercel (Gratis en 1 Minuto)

1. Entra en [vercel.com](https://vercel.com) e inicia sesión con tu cuenta de GitHub.
2. En tu panel de control, pulsa el botón **"Add New..."** (arriba a la derecha) y selecciona **"Project"**.
3. En la lista de repositorios, haz clic en **"Import"** junto a `enfoque-semanal`.
4. En la pantalla de configuración:
   - **Project Name:** déjalo como `enfoque-semanal` (o el nombre que prefieras).
   - **Framework Preset:** déjalo en **"Other"** (ya está configurado con `vercel.json`).
   - **Root Directory:** `./`
5. Haz clic en **"Deploy"**.
6. En 20 segundos Vercel te dará tu enlace oficial (por ejemplo: `https://enfoque-semanal.vercel.app`).
7. **Actualizaciones automáticas:** Cada vez que hagas `git push` a tu repositorio de GitHub, Vercel actualizará la web en vivo automáticamente sin que tengas que hacer nada más.

---

### Paso 3 (Opcional): Base de Datos en la Nube con Supabase
Si quieres que los datos se sincronicen en tiempo real entre el iPhone de Arantxa y tu ordenador:
1. Crea un proyecto gratuito en [Supabase](https://supabase.com).
2. En el Editor SQL de Supabase ejecuta:
```sql
create table if not exists app_storage (
  user_id text primary key,
  data jsonb not null,
  updated_at timestamp with time zone default timezone('utc'::text, now()) not null
);
```
3. En la aplicación, ve a Ajustes (⚙️) > *Sincronización en la Nube* e introduce tu Project URL y Anon Key.
