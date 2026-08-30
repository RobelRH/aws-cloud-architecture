import os

import psycopg2
from flask import Flask, jsonify

app = Flask(__name__)


@app.get("/")
def home():
    return jsonify(
        project="AWS Cloud Architecture",
        message="Application is running successfully"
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
            cursor.execute("SELECT version();")
            version = cursor.fetchone()[0]

        return jsonify(
            status="connected",
            database="PostgreSQL",
            version=version
        )

    except Exception as error:
        return jsonify(
            status="error",
            message=str(error)
        ), 500

    finally:
        if connection:
            connection.close()


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=80)