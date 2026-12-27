![Logo del Projecto](./resources/logo.png)

# Platform Training - PostgreSQL

Base de datos PostgreSQL 17 de **Platform Training**, una academia online. Es la única base de datos
del proyecto y es independiente de Smart-Shell.

## Demo en Vivo

**https://platform-training.bbg.pe**

Acceso demo: empresa `0000000001`, usuario `TEST`, contraseña `1073741824` (la tarjeta *Demo access* del login rellena el formulario y el código de verificación).

## Scripts

| Script | Propósito |
|--------|-----------|
| `src/scripts/docker/01-schema.sql` | Esquema (tablas `tbl_*`) generado desde las entidades JPA |
| `src/scripts/docker/02-data.sql` | Datos demo: empresa, usuarios, docente, módulo RR HH, curso, clases (YouTube) y comentarios |
| `src/scripts/docker/03-exam.sql` | Intentos de examen (`tbl_user_exam`) y banco de 20 preguntas del examen 1 |
| `src/scripts/docker/04-durations-votes.sql` | Duración real de los videos (`tbl_class.duration`) y un voto por usuario (`tbl_comment_vote`) |
| `src/scripts/docker/05-demo-content.sql` | Contenido demo: 5 módulos más (Logística, Comercial, Contabilidad y Finanzas, Tesorería, Producción), 8 cursos, clases con videos reales, docentes, exámenes y comentarios |
| `src/scripts/docker/06-showcase-comments.sql` | Comentarios del curso 1 (vitrina): autores ficticios con avatares ilustrados (sin acceso al login) y fechas relativas al día de ejecución |
| `src/scripts/docker/07-media.sql` | Catálogo de video autoalojado (`tbl_media_video`): estado `UPLOADED/PROCESSING/READY/FAILED`, metadatos, renditions HLS y crédito/licencia; lo usa `platform-training-server` |
| `src/scripts/docker/08-class-progress.sql` | Progreso de visualización en `tbl_user_class` (`last_position_seconds`, `watched_ranges` jsonb, `watched_seconds`, `completed_at`, `last_watched_at`), filas de `tbl_user_module` y origen del video por clase (`tbl_class.video_source` `YOUTUBE`/`HOSTED`, `id_media_video` → `tbl_media_video`) |
| `src/scripts/docker/09-hosted-videos.sql` | Pasa las clases a la copia propia de su video (servicio de medios, HLS 480p/720p), con autorización de Grupo TSI. Solo cambia una clase si su video existe en `tbl_media_video` con estado `READY`; en una BD nueva no hace nada y las clases siguen en YouTube |
| `src/scripts/docker/10-company-profile.sql` | Perfil de la empresa (`tbl_company_profile`, 1:1 con `tbl_company`) con los datos públicos de Grupo TSI (gtsi.pe): nombre, eslogan, descripción, misión, visión, cifras, contacto, redes y logo. Lo lee `GET /company/profile` para la tarjeta del inicio |
| `src/scripts/docker/11-new-courses.sql` | Contenido nuevo con 15 videos de Grupo TSI: módulos 7 (Analytics y Reportes) y 8 (Declaraciones y Tributos), cursos y exámenes 10-13 (Control de Asistencia y Solicitudes en RR HH, Factoring en Tesorería), clases 1001-1303 y 32 preguntas. Cada clase usa la copia propia del video (`HOSTED`) si está `READY` en `tbl_media_video`, si no YouTube; al volver a ejecutarlo completa el cambio. Agrega filas de progreso solo para los cursos nuevos de los usuarios que ya tienen progreso |
| `src/scripts/docker/12-demo-people.sql` | Limpieza de datos demo: docente 5 (Andrea Villanueva Castro) para el curso 1 y sus clases en lugar de "DEMO TEACHER", y nombres visibles para las cuentas demo (TEST = Valeria Ramos, ADMIN = Administrador TSI, USER = Martín Salas, ...) sin cambiar usuario ni contraseña |
| `src/scripts/docker/13-class-descriptions.sql` | Descripción corta y contenido markdown de las 94 clases con video, redactados viendo cada video (fotogramas y subtítulos). Mantiene los títulos del temario; las clases de los cursos nuevos se ubican por `id_video`. También copia la descripción a `tbl_media_video` |
| `src/scripts/maintenance/reset-demo.sql` | Restaura la demo al estado inicial: progreso (clase/curso/módulo y rangos vistos), intentos, votos y comentarios de usuarios; conserva los comentarios semilla (1-99 y 101-110) con sus likes y fechas relativas (no es un script de inicio) |

Los scripts de `docker/` se ejecutan desde `/docker-entrypoint-initdb.d` solo con el directorio de datos
vacío (primer arranque). Los cambios posteriores se aplican con `psql`; los scripts nuevos son idempotentes:

```bash
kubectl --context local-ha-admin -n platform-training exec -i postgres-statefulset-0 -- \
  psql -U platform_training -v ON_ERROR_STOP=1 < src/scripts/docker/04-durations-votes.sql
```

## Repositorios Relacionados

### Repositorio Actual
- [platform-training-postgres](https://github.com/luis122448/platform-training-postgres)

### Repositorios Relacionados

- [platform-training-angular](https://github.com/luis122448/platform-training-angular) — Frontend: aplicación web (Angular 16 + Tailwind).
- [platform-training-springboot](https://github.com/luis122448/platform-training-springboot) — Backend: API REST (Spring Boot 3.1 + Java 17).
- [platform-training-server](https://github.com/luis122448/platform-training-server) — Media: subida de video, transcodificación HLS y streaming firmado (FastAPI).
- [platform-training-bash](https://github.com/luis122448/platform-training-bash) — Despliegue: manifiestos de Kubernetes, GitLab CI y scripts.

Los repositorios se publican en GitHub y en el grupo **Platform Training** de GitLab (`git.bbg.pe/platform-training`), donde corren los pipelines.

## Configuración del Entorno

1. **Clonar el Repositorio**
    ```bash
    git clone https://github.com/luis122448/platform-training-postgres.git
    cd platform-training-postgres
    ```

2. **Levantar la base de datos local**
    ```bash
    export POSTGRES_PASSWORD='<password>'
    docker compose up -d --build
    psql -h localhost -U platform_training -d platform_training -c '\dt'
    ```

## Despliegue en Producción

- Imagen `harbor.bbg.pe/platform-training/platform-training-postgres`, construida por GitLab CI en cada push a `main`.
- StatefulSet `postgres-statefulset` en el namespace `platform-training`, PVC de 5Gi en la StorageClass `nas-aimax`
  (manifiesto en `platform-training-bash/kubernetes/10-postgres.yml`).
- El job de deploy es manual: un rollout reinicia el pod y los datos permanecen en el PVC.

Port-forward para desarrollo local contra el cluster:
```bash
kubectl --context local-ha-admin -n platform-training port-forward svc/postgres-service 15433:5432
```

## Contribuciones
Las contribuciones son bienvenidas. Siéntete libre de mejorar este proyecto, agregar nuevas características o corregir problemas identificados. Para contribuir, crea un Pull Request o abre un Issue.

## Licencia
Este proyecto está bajo la licencia MIT License.
