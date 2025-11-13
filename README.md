Flask WTForms demo

This project contains a minimal Flask application using Flask-WTF for a simple contact form. It is prepared to run inside a Python virtual environment and can be containerized with Docker.

Quick start (local with venv):

1. python3 -m venv .venv
2. source .venv/bin/activate
3. pip install -r requirements.txt
4. export FLASK_APP=app.py
5. flask run --host=0.0.0.0 --port=5000

Docker build and run:

1. docker build -t flask-form-demo .
2. docker run -p 5000:5000 flask-form-demo

Persistence with Docker Compose:

To keep the SQLite DB across rebuilds use the provided `docker-compose.yml` which mounts a Docker volume at `/data` (the app uses `/data/app.db`):

1. docker-compose up -d --build
2. open http://localhost:5000 and submit the form
3. docker-compose down
4. docker-compose up -d and the data will still be present

