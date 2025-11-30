"""
Shared data models for CEU Tracker
"""
from pydantic import BaseModel, EmailStr, Field
from typing import Optional, List
from datetime import datetime
from uuid import uuid4


class User(BaseModel):
    """User model"""
    user_id: str = Field(default_factory=lambda: str(uuid4()))
    email: EmailStr
    first_name: str
    last_name: str
    created_at: datetime = Field(default_factory=datetime.utcnow)
    updated_at: datetime = Field(default_factory=datetime.utcnow)


class Certification(BaseModel):
    """Certification model"""
    certification_id: str = Field(default_factory=lambda: str(uuid4()))
    user_id: str
    name: str
    issuing_organization: str
    certification_number: Optional[str] = None
    issue_date: datetime
    expiration_date: Optional[datetime] = None
    required_ceus: int = 0
    created_at: datetime = Field(default_factory=datetime.utcnow)
    updated_at: datetime = Field(default_factory=datetime.utcnow)


class CEU(BaseModel):
    """CEU (Continuing Education Unit) model"""
    ceu_id: str = Field(default_factory=lambda: str(uuid4()))
    user_id: str
    certification_id: str
    activity_name: str
    activity_type: str
    provider: str
    completion_date: datetime
    credits: float
    description: Optional[str] = None
    certificate_url: Optional[str] = None
    created_at: datetime = Field(default_factory=datetime.utcnow)
    updated_at: datetime = Field(default_factory=datetime.utcnow)
