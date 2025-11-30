# Use AWS Lambda Python base image
FROM public.ecr.aws/lambda/python:3.11

# Copy requirements and install dependencies
COPY requirements.txt ${LAMBDA_TASK_ROOT}/
RUN pip install --no-cache-dir -r requirements.txt

# Copy function code and shared modules
COPY functions/ ${LAMBDA_TASK_ROOT}/functions/
COPY shared/ ${LAMBDA_TASK_ROOT}/shared/

# Set the CMD to your handler
# This will be overridden by the specific function handler in Terraform
CMD ["functions.handler.lambda_handler"]
