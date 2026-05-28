# Curzas — Infraestructura

> Repositorio de orquestación del proyecto Curzas. Une el backend y el frontend mediante Docker Compose para desarrollo y despliegue local.

---

## Repositorios del proyecto

| Repo | Descripción | URL |
|------|-------------|-----|
| **Este repo** | Orquestación Docker | — |
| `strapi-curzas` | Backend Strapi + PostgreSQL | [Nnico0w0/strapi-curzas](https://github.com/Nnico0w0/strapi-curzas) |
| `curza-web-frontend` | Frontend React | [linkerx/curza-web-frontend](https://github.com/linkerx/curza-web-frontend) |

---

## Stack

| Capa | Tecnología |
|------|-----------|
| Backend (API + CMS) | Strapi v5 · Node.js · PostgreSQL |
| Frontend | React · TypeScript · Tailwind CSS |
| Infraestructura | Docker · Docker Compose |

---

## Qué hace especial este proyecto

> [!IMPORTANT]
> **Publicaciones aisladas por usuario y rol.**
> Cada usuario solo puede ver, crear y gestionar su propio contenido. No hay contenido compartido por defecto: cada perfil opera como un subsitio independiente dentro de la misma instancia de Strapi.

---

## Setup local

### 1. Clonar los repos

```bash
git clone git@github.com:Nnico0w0/strapi-curzas.git
cd strapi-curzas
```

Clonar el frontend dentro del mismo directorio:

```bash
git clone git@github.com:linkerx/curza-web-frontend.git frontend
```

### 2. Levantar con Docker

```bash
docker compose up --build
```

> [!TIP]
> El primer arranque puede tardar unos minutos mientras se construyen las imágenes y se inicializa la base de datos PostgreSQL.

Una vez levantado:

| Servicio | URL |
|---------|-----|
| Backend (Strapi) | http://localhost:1337 |
| Admin de Strapi | http://localhost:1337/admin |
| Frontend | http://localhost:5173 |
| PostgreSQL | localhost:5432 |

---

## Estructura esperada

```
strapi-curzas/          ← este repo
├── docker-compose.yml
├── Dockerfile
├── Dockerfile.frontend
├── backend/            ← submódulo / repo clonado
└── frontend/           ← repo curza-web-frontend clonado aquí
```

> [!WARNING]
> El `docker-compose.yml` espera que el frontend esté en `${DIR_FRONTEND}` y el backend en `${DIR_BACKEND}`. Respetá esa estructura al clonar.

---

## Variables de entorno

Antes de levantar sin Docker, configurá `backend/.env`. Ver instrucciones detalladas en el [README del backend](./backend/README.md).

> [!CAUTION]
> Nunca subas archivos `.env` al repositorio. El `docker-compose.yml` usa valores de ejemplo solo para desarrollo local.
