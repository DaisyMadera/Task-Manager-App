from app import create_app, db
from app.models import Category 

app = create_app()

with app.app_context():
    db.create_all()
    if Category.query.count() == 0:
        for name in ["School", "Work", "Personal"]:
            c = Category(name = name)
            db.session.add(c)
        db.session.commit()
        
if __name__ == "__main__":
    app.run(debug = True, port = 5001 )