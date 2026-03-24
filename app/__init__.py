from flask import Flask
from flask_sqlalchemy import SQLAlchemy

db = SQLAlchemy()

def create_app():
    app = Flask(__name__)
    app.config['SECRET_KEY'] = 'dev-secret-key'
    app.config['SQLALCHEMY_DATABASE_URI'] = (
        "postgresql+psycopg2://task_user:password123@localhost/task_manager_db"
        "?options=-csearch_path=appschema")
    app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False
    app.config["SQLALCHEMY_ECHO"] = True
    db.init_app(app)
    
    from .routes import main_bp
    app.register_blueprint(main_bp)
    return app
                   

    