# Final Project - Task Manager 

## Overveiw 
This project is a checklist web application built with Flask and PostgreSQl.

Features: 
- List tasks for user
- Create new tasks
- Mark tasks complete or delete them
- Show overdue tasks
- Fetch motivational quotes from an external API and save them

External data source:
- Quote are fetched from `https://quotes-api-self.vercel.app/quote` and saved into the `quotes` table. 

There are 5 main tables in the database :
-`users`
-`tasks`
-`categories`
-`task_notes`
-`quotes`(outside date source table)

All tables have primary keys and foreign keys, and are designed in 3NF.

## Files Included 
- `run.py` - starts the Flask web application
-`app/__init__.py`- Flask app factory and database configuration
-`app/models.py` - SQLAlchemy models (`User`, `Task`, `Category`, `TaskNote`,`Quote`)
-`app/services.py` - service layer (`TaskManager`, `QuoteService`)
-`app/handlers.py`- request handlers that connect routes to services
-`app/routes.py` - Flask routes / URL mappings
-`app/templates/` - HTML templates for tasks and quotes pages 
-`requirements.txt` - Python dependencies 
-`schema_only.sql` - PostgresSQL schema dump (tables, PKs, FKs, no data)
-`data_only.sql` - PostgreSQL data dump (table rows only)
-`README.md` - overveiw an instructions to run web app 

## Requirements
To run the project you need:

-Python 3
-PostgresSQL
-`pip` (Python package manager)

## Database Setup
The Flask app is configured to use this database URL (see `app/__init__.py`):
```python
"postgresql+psycopg2://task_user:password123@localhost/task_manager_db?options=-csearch_path=appschema"