import smtplib
from email.mime.text import MIMEText

EMAIL = "yourgmail@gmail.com"
PASSWORD = "app_password"

def send_absent_email(student_email):

    msg = MIMEText(
    "Dear Student, you were marked absent for today's class."
    )

    msg['Subject'] = "Attendance Alert"
    msg['From'] = EMAIL
    msg['To'] = student_email

    server = smtplib.SMTP_SSL('smtp.gmail.com',465)
    server.login(EMAIL,PASSWORD)

    server.sendmail(EMAIL,student_email,msg.as_string())

    server.quit()