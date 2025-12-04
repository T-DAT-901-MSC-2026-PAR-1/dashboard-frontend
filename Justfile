default:
    just -l

# Start docker dev env
up:
    docker compose up --build -d

down:
    docker compose down --volumes