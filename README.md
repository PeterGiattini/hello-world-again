# Hello World Flask Application

A simple "Hello, World!" web application built with Python and Flask.

## Features

- Beautiful, modern UI with gradient background and glassmorphism design
- RESTful API endpoint (`/api/hello`)
- Interactive button to test the API
- Responsive design that works on all devices

## Prerequisites

- Python 3.7 or higher
- pip (Python package installer)

## Installation

1. Clone this repository:
   ```bash
   git clone <your-repo-url>
   cd hello-world-again
   ```

2. Create a virtual environment (recommended):
   ```bash
   python -m venv venv
   source venv/bin/activate  # On Windows: venv\Scripts\activate
   ```

3. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```

## Running the Application

1. Start the Flask development server:
   ```bash
   python app.py
   ```

2. Open your web browser and navigate to:
   ```
   http://localhost:5000
   ```

3. You should see the "Hello, World!" page with a beautiful gradient background.

## API Endpoints

- `GET /` - Main page with the Hello World interface
- `GET /api/hello` - JSON API endpoint that returns `{"message": "Hello, World!"}`

## Project Structure

```
hello-world-again/
├── app.py              # Main Flask application
├── requirements.txt    # Python dependencies
├── .gitignore         # Git ignore file
├── README.md          # This file
└── templates/
    └── index.html     # HTML template
```

## Development

The application runs in debug mode by default, which means:
- Code changes will automatically reload the server
- Detailed error messages are displayed
- The server is accessible from other devices on the network

## Customization

You can easily customize the application by:
- Modifying the HTML template in `templates/index.html`
- Adding new routes in `app.py`
- Updating the styling in the `<style>` section of the HTML file

## License

This project is open source and available under the MIT License. 
