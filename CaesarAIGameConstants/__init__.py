import os
from enum import Enum
from pydantic import BaseModel
from dotenv import load_dotenv
load_dotenv("CaesarAIGameConstants/.env")  # Load environment variables from .env file


class CaesarAIGameConstants:
    IGDB_CLIENT_ID=os.environ.get("IGDB_CLIENT_ID")
    IGDB_CLIENT_SECRET=os.environ.get("IGDB_CLIENT_SECRET")