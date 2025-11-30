"""
Shared validation functions for CEU Tracker
"""
import re
from typing import Dict, Any, List, Optional
from datetime import datetime


def validate_email(email: str) -> bool:
    """Validate email format"""
    pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
    return bool(re.match(pattern, email))


def validate_required_fields(data: Dict[str, Any], required_fields: List[str]) -> Optional[str]:
    """
    Validate that all required fields are present

    Args:
        data: Dictionary to validate
        required_fields: List of required field names

    Returns:
        Error message if validation fails, None if successful
    """
    missing_fields = [field for field in required_fields if field not in data]

    if missing_fields:
        return f"Missing required fields: {', '.join(missing_fields)}"

    return None


def validate_date_format(date_string: str) -> bool:
    """Validate date string format (ISO 8601)"""
    try:
        datetime.fromisoformat(date_string.replace('Z', '+00:00'))
        return True
    except ValueError:
        return False


def validate_credits(credits: float) -> bool:
    """Validate CEU credits value"""
    return credits > 0 and credits <= 100


def sanitize_string(value: str, max_length: int = 500) -> str:
    """Sanitize string input"""
    if not isinstance(value, str):
        return ""

    # Remove leading/trailing whitespace
    value = value.strip()

    # Limit length
    if len(value) > max_length:
        value = value[:max_length]

    return value
