"""
Shared utility functions for CEU Tracker
"""
import os
import boto3
from typing import Dict, Any, Optional, List
from decimal import Decimal
import json


# Initialize AWS clients
dynamodb = boto3.resource('dynamodb')


class DynamoDBHelper:
    """Helper class for DynamoDB operations"""

    def __init__(self, table_name: str):
        self.table = dynamodb.Table(table_name)

    def get_item(self, key: Dict[str, Any]) -> Optional[Dict[str, Any]]:
        """Get item from DynamoDB"""
        try:
            response = self.table.get_item(Key=key)
            return response.get('Item')
        except Exception as e:
            print(f"Error getting item: {str(e)}")
            raise

    def put_item(self, item: Dict[str, Any]) -> None:
        """Put item in DynamoDB"""
        try:
            self.table.put_item(Item=item)
        except Exception as e:
            print(f"Error putting item: {str(e)}")
            raise

    def update_item(self, key: Dict[str, Any], update_expression: str,
                    expression_values: Dict[str, Any]) -> Dict[str, Any]:
        """Update item in DynamoDB"""
        try:
            response = self.table.update_item(
                Key=key,
                UpdateExpression=update_expression,
                ExpressionAttributeValues=expression_values,
                ReturnValues='ALL_NEW'
            )
            return response.get('Attributes', {})
        except Exception as e:
            print(f"Error updating item: {str(e)}")
            raise

    def delete_item(self, key: Dict[str, Any]) -> None:
        """Delete item from DynamoDB"""
        try:
            self.table.delete_item(Key=key)
        except Exception as e:
            print(f"Error deleting item: {str(e)}")
            raise

    def query(self, key_condition_expression: str,
              expression_values: Dict[str, Any],
              index_name: Optional[str] = None) -> List[Dict[str, Any]]:
        """Query items from DynamoDB"""
        try:
            kwargs = {
                'KeyConditionExpression': key_condition_expression,
                'ExpressionAttributeValues': expression_values
            }
            if index_name:
                kwargs['IndexName'] = index_name

            response = self.table.query(**kwargs)
            return response.get('Items', [])
        except Exception as e:
            print(f"Error querying items: {str(e)}")
            raise


def decimal_to_float(obj: Any) -> Any:
    """Convert Decimal objects to float for JSON serialization"""
    if isinstance(obj, Decimal):
        return float(obj)
    elif isinstance(obj, dict):
        return {k: decimal_to_float(v) for k, v in obj.items()}
    elif isinstance(obj, list):
        return [decimal_to_float(item) for item in obj]
    return obj


def parse_json_body(event: Dict[str, Any]) -> Dict[str, Any]:
    """Parse JSON body from API Gateway event"""
    body = event.get('body', '{}')
    if isinstance(body, str):
        return json.loads(body)
    return body
