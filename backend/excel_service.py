import pandas as pd

def generate_excel(subject_id, db):

    query = """
    SELECT student_registration_number, date, status
    FROM attendance
    WHERE subject_id=%s
    """

    df = pd.read_sql(query, db, params=[subject_id])

    pivot = df.pivot_table(
        index="student_registration_number",
        columns="date",
        values="status",
        aggfunc="first"
    )

    pivot.replace({
        "present":"P",
        "absent":"A"
    }, inplace=True)

    pivot.to_excel(f"attendance_subject_{subject_id}.xlsx")
    