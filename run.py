"""Start the web application: python run.py  ->  open http://127.0.0.1:5000"""
from app import create_app

app = create_app()

if __name__ == "__main__":
    app.run(debug=True)
