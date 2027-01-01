# Pagination in relational databases
This is a small project developed for DBD exam synopsis, investigating the correctness and performance of offset and keyset pagination in PostgreSQL.

Prerequisites: Docker and Docker Compose

## Setup
Start the container with: docker compose up -d
Initialize the db schema with: docker compose exec postgres psql -U postgres -d paginationdb -f /sql/01-schema.sql

### Experiments
Run the correctness experiments: docker compose exec postgres psql -U postgres -d paginationdb -f /sql/03-test-correctness.sql

For the performance experiments:
Generate the dataset: docker compose exec postgres psql -U postgres -d paginationdb -f /sql/04-seed-performance.sql
Run experiments without index: docker compose exec postgres psql -U postgres -d paginationdb -f /sql/05-test-performance.sql
Create index: docker compose exec postgres psql -U postgres -d paginationdb -f /sql/06-create-index.sql
Run experiments with index: docker compose exec postgres psql -U postgres -d paginationdb -f /sql/05-test-performance.sql

### Evidence
The evidence can be found in docs/evidence