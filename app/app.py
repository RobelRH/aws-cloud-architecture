import os

import psycopg2
from flask import Flask, jsonify

app = Flask(__name__)


@app.get("/")
def home():
    return jsonify(
        project="AWS Cloud Architecture Showcase.",
        message="Application is running successfully."
    )


@app.get("/health")
def health():
    return jsonify(status="healthy")


@app.get("/db")
def database_check():
    connection = None

    try:
        connection = psycopg2.connect(
            host=os.environ["DB_HOST"],
            database=os.environ["DB_NAME"],
            user=os.environ["DB_USER"],
            password=os.environ["DB_PASSWORD"],
            port=5432,
            connect_timeout=5,
        )

        with connection.cursor() as cursor:
            cursor.execute("""
                CREATE TABLE IF NOT EXISTS app_status (
                    id SERIAL PRIMARY KEY,
                    message VARCHAR(255) NOT NULL,
                    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
                );
            """)

            cursor.execute(
                "INSERT INTO app_status (message) VALUES (%s) RETURNING id;",
                ("Database connection successful",)
            )

            inserted_id = cursor.fetchone()[0]

            cursor.execute(
                "SELECT id, message, created_at FROM app_status WHERE id = %s;",
                (inserted_id,)
            )

            record = cursor.fetchone()

        connection.commit()

        return jsonify(
            status="connected",
            database="PostgreSQL",
            record={
                "id": record[0],
                "message": record[1],
                "created_at": record[2].isoformat()
            }
        )

    except Exception as error:
        if connection:
            connection.rollback()

        return jsonify(
            status="error",
            message=str(error)
        ), 500

    finally:
        if connection:
            connection.close()


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=80)