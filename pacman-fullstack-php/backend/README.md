# Backend

PHP-based RESTful API for Pacman game score management.

## Setup

### Requirements
- PHP 7.4+

### Running the Development Server

```bash
php -S localhost:8000
```

The server will be available at `http://localhost:8000`

### Endpoints

- `GET /api/health` - Health check
- `GET /api/scores` - Get top 10 scores
- `POST /api/scores` - Submit a new score

### Environment Variables

- `PORT` - Server port (default: 8080)

### Data Storage

Scores are stored in `data/scores.csv` with the following format:
```
NAME|SCORE|TIMESTAMP
```

Each line represents one score entry.

## Deployment

### Option 1: Traditional Web Hosting
Deploy the `backend/` directory to any PHP hosting provider:
- SiteGround
- Bluehost
- HostGator
- GoDaddy
- Kinsta

Make sure the `data/` directory is writable by the PHP process.

### Option 2: VPS/Dedicated Server
Setup PHP with Nginx or Apache on your server and configure to serve requests.

### Option 3: Docker
Create a Dockerfile:

```dockerfile
FROM php:8.2-cli
WORKDIR /app
COPY . .
RUN mkdir -p data && chmod 777 data
EXPOSE 8000
CMD ["php", "-S", "0.0.0.0:8000"]
```

Build and run:
```bash
docker build -t pacman-php-api .
docker run -p 8000:8000 -v $(pwd)/data:/app/data pacman-php-api
```

## Development

The API uses plain PHP with no external dependencies. All CORS headers are handled automatically.
