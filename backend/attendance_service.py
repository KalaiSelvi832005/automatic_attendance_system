from datetime import date

def mark_attendance(db, subject_id, present_students, all_students):

    today = date.today()

    for student in all_students:

        if student in present_students:
            status = "present"
        else:
            status = "absent"

        db.execute(
        """
        INSERT INTO attendance
        (student_registration_number, subject_id, date, status)
        VALUES (%s,%s,%s,%s)
        """,
        (student, subject_id, today, status)
        )

    db.commit()