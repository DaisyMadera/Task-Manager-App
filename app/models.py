from datetime import datetime
from . import db

class User(db.Model):
    __tablename__ = 'users'
    
    id = db.Column(db.Integer, primary_key = True)
    name = db.Column (db.String(80), nullable = False)
    email = db.Column(db.String(120), unique = True, nullable = False)
    password = db.Column(db.String(128), nullable = False)
    
    tasks = db.relationship('Task', backref = 'user', lazy = True)
    quotes = db.relationship('Quote', backref = 'user', lazy = True)
    
    def check_password (self, password: str) -> bool:
        return self.password == password

class Category(db.Model):
    __tablename__ = 'categories'
    
    id = db.Column (db.Integer, primary_key = True)
    name = db.Column(db.String(80), nullable = False)
    
    tasks = db.relationship ('Task', backref = 'category', lazy = True)

class Task(db.Model):
    __tablename__ = 'tasks'
    
    id = db.Column(db.Integer, primary_key = True)
    title = db.Column(db.String(200), nullable = False)
    description = db.Column(db.Text)
    due_date = db.Column(db.DateTime)
    status = db.Column(db.String(20), default = 'pending', nullable = False )
    
    user_id = db.Column(db.Integer, db.ForeignKey('users.id'), nullable = False)
    category_id = db.Column(db.Integer, db.ForeignKey('categories.id'))
    
    notes = db.relationship('TaskNote', backref = 'task', lazy = True)
    
    def is_complete(self) -> bool:
        return self.status == 'complete'
    def is_overdue(self) -> bool:
        return(
            self.due_date is not None
            and self.due_date < datetime.now()
            and self.status != 'complete'
        )
class TaskNote(db.Model):
    __tablename__ = 'task_notes'
    
    id = db.Column(db.Integer, primary_key = True)
    content = db.Column(db.Text, nullable = False)
    created_at = db.Column(db.DateTime, default = datetime.now, nullable = False)
    
    task_id = db.Column(db.Integer, db.ForeignKey('tasks.id'), nullable = False)
    
class Quote(db.Model):
    __tablename__ = 'quotes'
    
    id = db.Column(db.Integer, primary_key = True)
    text = db.Column(db.Text, nullable = False)
    author = db.Column(db.String(120))
    saved_at = db.Column(db.DateTime, default = datetime.now, nullable = False)
    user_id = db.Column(db.Integer, db.ForeignKey('users.id'), nullable = False)
