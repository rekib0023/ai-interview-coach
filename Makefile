.PHONY: install dev-frontend dev-backend dev-backend-learning dev-worker infra-up infra-down dev-all db-migrate

install:
	@echo "Installing dependencies..."
	cd frontend && npm install
	cd backend && uv sync
	cd backend-learning && uv sync

dev-frontend:
	@echo "Starting frontend..."
	cd frontend && npm run dev

dev-backend:
	@echo "Starting backend..."
	cd backend && uv run uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload

dev-backend-learning:
	@echo "Starting learning backend..."
	cd backend-learning && uv run uvicorn src.main:app --host 0.0.0.0 --port 8001 --reload

dev-worker:
	@echo "Starting worker..."
	cd backend-learning && uv run arq src.workers.tasks.WorkerSettings

infra-up:
	@echo "Starting infrastructure..."
	docker compose up -d postgres redis neo4j

infra-down:
	@echo "Stopping infrastructure..."
	docker compose down

db-migrate:
	@echo "Running migrations..."
	cd backend && uv run alembic upgrade head
	cd backend-learning && uv run alembic upgrade head
