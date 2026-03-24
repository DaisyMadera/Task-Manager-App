from typing import List, Optional
from . import db
from .models import User, Task, Category, TaskNote, Quote
from datetime import datetime 

class TaskManager:
    
    def get_user_by_email(self, email: str) -> Optional[User]:
        return User.query.filter_by(email = email).first()
    
    def get_tasks_for_user(self, user: User) -> List[Task]:
        return Task.query.filter_by(user_id = user.id).order_by(Task.due_date).all()
    
    def get_task(self, task_id: int) -> Optional[Task]:
        return Task.query.get(task_id)
    
    def create_task(self, user: User, title: str, description: str, 
                    category_id: int = None, due_date: datetime = None) -> Task:
        task = Task(
            title = title,
            description = description,
            user_id = user.id,
            category_id = category_id,
            due_date = due_date 
        )
        db.session.add(task)
        db.session.commit()
        return task
    
    def update_task(self, task_id: int, **kwargs) -> Optional[Task]:
        task = self.get_task(task_id)
        if not task:
            return None
        for key, value in kwargs.items():
            if hasattr(task, key):
                setattr(task, key, value)
        db.session.commit()
        return task
    
    def delete_task(self, task_id: int) -> bool:
        task = self.get_task(task_id)
        if not task:
            return False 

        TaskNote.query.filter_by(task_id=task.id).delete()
        db.session.delete(task)
        db.session.commit()
        return True
    
    def set_complete(self, task_id: int) -> bool:
        task = self.get_task(task_id)
        if not task:
            return False
        task.status = 'complete'
        db.session.commit()
        return True
    def add_note_to_task(self, task_id: int, content: str) -> Optional[TaskNote] :
        task = self.get_task(task_id)
        if not task:
            return None
        note = TaskNote(task_id = task.id, content = content)
        db.session.add(note)
        db.session.commit()
        return note
    
    def get_categories(self):
        return Category.query.order_by(Category.name).all()
    
    def create_category(self, name: str) -> Category:
        category_name = Category(name = name)
        db.session.add(category_name)
        db.session.commit()
        return category_name

import requests
class QuoteService:
    API_URL = "https://quotes-api-self.vercel.app/quote"
    
    def fetch_quote(self) -> dict:
        try:
            response = requests.get(self.API_URL, timeout = 5)
            response.raise_for_status()
            data = response.json()
            return {
                "text": data.get("quote", "Keep going."),
                "author": data.get("author", "Unknown")
                
            }
        except Exception as e:
            return {
                "text": "Keep going. You're doing great!",
                "author": "System"
            }   
    def save_quote_for_user(self, user: User, text: str, author: str) -> Quote:
        quote = Quote(user_id = user.id, text = text, author = author)
        db.session.add(quote)
        db.session.commit()
        return quote
    
    def get_saved_quotes(self, user: User):
        return Quote.query.filter_by(user_id = user.id).order_by(Quote.saved_at.desc()).all()
    