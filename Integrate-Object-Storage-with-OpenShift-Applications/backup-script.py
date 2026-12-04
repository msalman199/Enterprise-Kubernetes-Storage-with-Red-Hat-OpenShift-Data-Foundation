import boto3
import os
from datetime import datetime

# S3 Configuration
S3_ENDPOINT = os.environ.get('S3_ENDPOINT', 'http://minio-api:9000')
S3_ACCESS_KEY = os.environ.get('S3_ACCESS_KEY', 'minioadmin')
S3_SECRET_KEY = os.environ.get('S3_SECRET_KEY', 'minioadmin123')
SOURCE_BUCKET = 'app-data'
BACKUP_BUCKET = 'app-data-backup'

s3_client = boto3.client(
    's3',
    endpoint_url=S3_ENDPOINT,
    aws_access_key_id=S3_ACCESS_KEY,
    aws_secret_access_key=S3_SECRET_KEY
)

def create_backup():
    try:
        # Create backup bucket if it doesn't exist
        try:
            s3_client.head_bucket(Bucket=BACKUP_BUCKET)
        except:
            s3_client.create_bucket(Bucket=BACKUP_BUCKET)
            print(f"Created backup bucket: {BACKUP_BUCKET}")
        
        # List objects in source bucket
        response = s3_client.list_objects_v2(Bucket=SOURCE_BUCKET)
        
        if 'Contents' not in response:
            print("No objects to backup")
            return
        
        backup_timestamp = datetime.now().strftime('%Y%m%d_%H%M%S')
        
        for obj in response['Contents']:
            source_key = obj['Key']
            backup_key = f"{backup_timestamp}/{source_key}"
            
            # Copy object to backup bucket
            copy_source = {'Bucket': SOURCE_BUCKET, 'Key': source_key}
            s3_client.copy_object(
                CopySource=copy_source,
                Bucket=BACKUP_BUCKET,
                Key=backup_key
            )
            print(f"Backed up: {source_key} -> {backup_key}")
        
        print(f"Backup completed with timestamp: {backup_timestamp}")
        
    except Exception as e:
        print(f"Backup failed: {e}")

if __name__ == '__main__':
    create_backup()
