import sqlite3

def get_task_unsafe(user_id):
    conn = sqlite3.connect("tasks.db")
    cursor = conn.cursor()
    # cursor.execute("SELECT * FROM tasks WHERE id=" + user_id)
    cursor.execute("SELECT * FROM tasks WHERE id=?", (user_id,))
    return cursor.fetchone()