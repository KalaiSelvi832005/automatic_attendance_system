from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from routers import teacher_router
from routers import attendance_router
from routers import alert_router

app = FastAPI()

# Enable CORS for Flutter Web
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Routers
app.include_router(teacher_router.router)
app.include_router(attendance_router.router)
app.include_router(alert_router.router)