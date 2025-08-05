# Hello World Flask Application

A simple "Hello, World!" web application built with Python, Flask, and uv.

## Features

- Beautiful, modern UI with gradient background and glassmorphism design
- RESTful API endpoint (`/api/hello`)
- Interactive button to test the API
- Responsive design that works on all devices
- Production-ready with Gunicorn
- Docker containerization

## Prerequisites

- Python 3.8 or higher
- uv (modern Python package manager)

## Installation

1. Clone this repository:
   ```bash
   git clone <your-repo-url>
   cd hello-world-again
   ```

2. Install dependencies using uv:
   ```bash
   uv sync
   ```

## Running the Application

### Development Mode
```bash
uv run python app.py
```

### Production Mode
```bash
uv run gunicorn -c gunicorn.conf.py wsgi:app
```

### Docker
```bash
# Build the container
docker build -t hello-world-again .

# Run the container
docker run -d -p 5000:5000 --name hello-world-app hello-world-again
```

3. Open your web browser and navigate to:
   ```
   http://localhost:5000
   ```

## API Endpoints

- `GET /` - Main page with the Hello World interface
- `GET /api/hello` - JSON API endpoint that returns `{"message": "Hello, World!"}`

## Project Structure

```
hello-world-again/
├── app.py              # Main Flask application
├── wsgi.py             # WSGI entry point for Gunicorn
├── gunicorn.conf.py    # Gunicorn configuration
├── pyproject.toml      # Project configuration and dependencies
├── uv.lock             # Locked dependency versions
├── Dockerfile          # Docker container configuration
├── .dockerignore       # Docker ignore file
├── .gitignore          # Git ignore file
├── README.md           # This file
└── templates/
    └── index.html      # HTML template
```

## Development

The application runs in debug mode by default, which means:
- Code changes will automatically reload the server
- Detailed error messages are displayed
- The server is accessible from other devices on the network

## Dependencies

- **Flask** - Web framework
- **Gunicorn** - Production WSGI server (optional dependency)

## Customization

You can easily customize the application by:
- Modifying the HTML template in `templates/index.html`
- Adding new routes in `app.py`
- Updating the styling in the `<style>` section of the HTML file

## License

This project is open source and available under the MIT License. 
