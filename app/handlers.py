from flask import render_template, request, redirect, url_for
from datetime import datetime
from .services import TaskManager, QuoteService
from .models import User
from . import db

class TaskHandler:
    def __init__(self):
        self.task_manager = TaskManager()
        self.quote_service = QuoteService()
        
    def _get_user(self) -> User:
        user = User.query.filter_by(email = "demo@example.com").first()
        if not user:
            user = User (name = "Demo User", email = "demo@example.com", password = "pass")
            db.session.add(user)
            db.session.commit()
            
        return user 
    
    def list_tasks(self):
        user = self._get_user()
        tasks = self.task_manager.get_tasks_for_user(user)
        categories = self.task_manager.get_categories()
        return render_template("task_list.html", user = user, 
                               tasks = tasks, categories = categories)
        
    def create_task(self):
        user = self._get_user()
        categories = self.task_manager.get_categories()
        if request.method == "POST":
            title = request.form.get("title", "").strip()
            description = request.form.get("description", "").strip()
            string_date = request.form.get("due_date", "").strip()
            
            string_category = request.form.get("category_id")
            if string_category:
                category_id = int(string_category)
            else:
                category_id = None
                
            
            due_date = None
            
            if string_date:
                due_date = datetime.strptime(string_date, "%Y-%m-%d").date()
                
                
            self.task_manager.create_task(
                user = user,
                title = title,
                description = description,
                category_id = category_id,
                due_date = due_date
            )
            return redirect(url_for("main.list_tasks"))
        
        return render_template("task_form.html", categories = categories)
    
    def delete_task(self, task_id: int):
        self.task_manager.delete_task(task_id)
        return redirect(url_for("main.list_tasks"))
    
    def complete_task(self, task_id: int):
        self.task_manager.set_complete(task_id)
        return redirect(url_for("main.list_tasks"))
    
    def add_task_note(self, task_id: int):
        content = request.form.get("note", "").strip()
        if content:
            self.task_manager.add_note_to_task(task_id, content)
        return redirect(url_for("main.list_tasks"))
    
    def show_quotes(self):
        user = self._get_user()
        saved_quotes = self.quote_service.get_saved_quotes(user)
        return render_template("quote_list.html", saved_quotes = saved_quotes)
    
    def fetch_saved_quotes(self):
        user = self._get_user()
        data = self.quote_service.fetch_quote()
        self.quote_service.save_quote_for_user(user, data["text"], data["author"])
        return redirect(url_for("main.show_quotes"))
    
