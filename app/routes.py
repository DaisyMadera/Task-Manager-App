from flask import Blueprint
from .handlers import TaskHandler

main_bp = Blueprint("main", __name__)
handler = TaskHandler()

@main_bp.route("/")
def list_tasks():
    return handler.list_tasks()

@main_bp.route("/tasks/new", methods = ["GET", "POST"])
def create_task():
    return handler.create_task()

@main_bp.route("/tasks/<int:task_id>/delete", methods = ["GET", "POST"])
def delete_task(task_id):
    return handler.delete_task(task_id)

@main_bp.route("/tasks/<int:task_id>/complete", methods=["GET", "POST"])
def complete_task(task_id):
    return handler.complete_task(task_id)

@main_bp.route("/quotes")
def show_quotes():
    return handler.show_quotes()

@main_bp.route("/quotes/fetch")
def fetch_quote():
    return handler.fetch_saved_quotes()

@main_bp.route("/tasks/<int:task_id>/notes/new", methods = ["POST"])
def add_task_note(task_id):
    return handler.add_task_note(task_id)