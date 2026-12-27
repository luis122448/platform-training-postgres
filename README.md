![Logo del Projecto](./resources/logo.png)

# Platform Training - PostgreSQL

PostgreSQL 17 database for **Platform Training** (online training academy). It is the only
database of the project and is independent from Smart-Shell.

## Contents

| Script | Purpose |
|--------|---------|
| `src/scripts/docker/01-schema.sql` | Schema (tables `tbl_*`), generated from the Spring Boot JPA entities |
| `src/scripts/docker/02-data.sql` | Demo data: company, users, teacher, module RR HH, course, classes (YouTube) and comments |
| `src/scripts/docker/03-exam.sql` | Exam attempts table (`tbl_user_exam`) and the 20-question bank for exam 1 |
| `src/scripts/docker/04-durations-votes.sql` | Real video durations (`tbl_class.duration`) and one vote per user per comment (`tbl_comment_vote`) |

The scripts run automatically from `/docker-entrypoint-initdb.d` only when the data directory is
empty (first start). Later schema changes must be applied manually with `psql`; new scripts are
written idempotently so they can be run against an existing database:

```bash
kubectl --context local-ha-admin -n platform-training exec -i postgres-statefulset-0 -- \
  psql -U platform_training -v ON_ERROR_STOP=1 < src/scripts/docker/04-durations-votes.sql
```

Demo login: company `0000000001`, user `TEST`, password `1073741824`.

## Demo reset

`src/scripts/maintenance/reset-demo.sql` (not an init script) restores the seed state: removes
progress, exam attempts, votes and user comments, and resets the seed like counters. The backend
smoke test (`platform-training-springboot/scripts/smoke-test.sh`) expects this clean state.

## Local development

```bash
export POSTGRES_PASSWORD='<password>'
docker compose up -d --build
psql -h localhost -U platform_training -d platform_training -c '\dt'
```

## Production (local-ha cluster)

- Image: `harbor.bbg.pe/platform-training/platform-training-postgres`, built by GitLab CI on
  every push to `main` (`.gitlab-ci.yml`).
- Runs as StatefulSet `postgres-statefulset` in namespace `platform-training`, PVC 5Gi on
  StorageClass `nas-aimax`. Manifests: `platform-training-bash/kubernetes/10-postgres.yml`.
- The deploy job is manual: a rollout restarts the pod, data stays on the PVC.

Port-forward for local development against the cluster:

```bash
kubectl --context local-ha-admin -n platform-training port-forward svc/postgres-service 15433:5432
```

## License
MIT License.
