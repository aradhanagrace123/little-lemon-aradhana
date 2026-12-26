"""Small Python client for the Little Lemon MySQL stored procedures."""
import os
import mysql.connector
from dotenv import load_dotenv

load_dotenv()

def connect():
    return mysql.connector.connect(
        host=os.getenv("DB_HOST", "localhost"),
        port=int(os.getenv("DB_PORT", "3306")),
        user=os.getenv("DB_USER", "root"),
        password=os.getenv("DB_PASSWORD", ""),
        database=os.getenv("DB_NAME", "little_lemon"),
    )

def call_procedure(name, args=()):
    # Procedure names are fixed in this file; do not pass untrusted user input
    # as a procedure name.
    allowed = {
        "GetMaxQuantity", "ManageBooking", "UpdateBooking",
        "AddBooking", "CancelBooking"
    }
    if name not in allowed:
        raise ValueError("Unknown procedure")
    db = connect()
    try:
        cursor = db.cursor()
        cursor.callproc(name, args)
        for result in cursor.stored_results():
            for row in result.fetchall():
                print(row)
        db.commit()
        cursor.close()
    finally:
        db.close()

if __name__ == "__main__":
    print("1. Get maximum order quantity")
    print("2. Check a booking")
    choice = input("Choose 1 or 2: ").strip()
    if choice == "1":
        call_procedure("GetMaxQuantity")
    elif choice == "2":
        booking_id = int(input("Booking ID: "))
        call_procedure("ManageBooking", (booking_id,))
    else:
        print("Please choose 1 or 2.")
