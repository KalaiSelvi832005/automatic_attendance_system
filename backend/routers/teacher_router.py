from fastapi import APIRouter

router = APIRouter(prefix="/teacher", tags=["Teacher"])

@router.post("/login")
def teacher_login(data: dict):

    email = data.get("email")
    password = data.get("password")

    if email == "test@test.com" and password == "123456":
        return {
            "status": "success",
            "teacher_id": 1,
            "name": "Demo Teacher"
        }

    return {"status": "failed"}
    

@router.get("/subjects")
def get_subjects():

    return [
        {"id": 1, "name": "Artificial Intelligence"},
        {"id": 2, "name": "Machine Learning"},
        {"id": 3, "name": "Computer Networks"}
    ]