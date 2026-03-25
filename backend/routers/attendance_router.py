from fastapi import APIRouter, UploadFile, File

router = APIRouter(prefix="/attendance", tags=["Attendance"])


@router.post("/upload-photo")
async def upload_photo(file: UploadFile = File(...)):

    return {
        "message": "Attendance processed",
        "present_students": [
            {"roll_no": "21CS01", "name": "Arun"},
            {"roll_no": "21CS02", "name": "Divya"}
        ]
    }


@router.get("/report")
def attendance_report():

    return [
        {"roll_no": "21CS01", "name": "Arun", "status": "Present"},
        {"roll_no": "21CS02", "name": "Divya", "status": "Present"},
        {"roll_no": "21CS03", "name": "Kumar", "status": "Absent"}
    ]


@router.get("/download-excel")
def download_excel():

    return {
        "message": "Excel generated",
        "file": "attendance.xlsx"
    }