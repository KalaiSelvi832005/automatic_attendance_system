def check_continuous_absence(db):

    query = """
    SELECT student_registration_number,
    COUNT(*) as absent_days
    FROM attendance
    WHERE status='absent'
    GROUP BY student_registration_number
    HAVING COUNT(*) >=3
    """

    result = db.execute(query)

    for row in result:

        print("Alert:", row.student_registration_number)