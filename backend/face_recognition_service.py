import face_recognition
import numpy as np
import cv2

def encode_face(image_path):

    image = face_recognition.load_image_file(image_path)

    encodings = face_recognition.face_encodings(image)

    if len(encodings) > 0:
        return encodings[0].tolist()

    return None


def recognize_faces(group_photo, known_encodings, known_ids):

    image = face_recognition.load_image_file(group_photo)

    face_locations = face_recognition.face_locations(image)

    face_encodings = face_recognition.face_encodings(image, face_locations)

    matched_students = []

    for face in face_encodings:

        matches = face_recognition.compare_faces(known_encodings, face)

        if True in matches:
            match_index = matches.index(True)
            matched_students.append(known_ids[match_index])

    return matched_students