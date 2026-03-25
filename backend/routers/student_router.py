from fastapi import APIRouter

router = APIRouter(prefix="/students", tags=["Students"])


@router.get("/")
def student_list():
    return {"message": "List of students"}


@router.post("/register")
def register_student():
    return {"message": "Student registered"}