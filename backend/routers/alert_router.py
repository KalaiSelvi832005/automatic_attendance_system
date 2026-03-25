from fastapi import APIRouter

router = APIRouter(prefix="/alerts", tags=["Alerts"])


@router.get("/")
def absence_alerts():

    return [
        {
            "student": "Kumar",
            "roll_no": "21CS03",
            "absent_days": 3
        },
        {
            "student": "Rahul",
            "roll_no": "21CS10",
            "absent_days": 4
        }
    ]