from flask import Flask, request, jsonify, render_template_string
import boto3
from botocore.exceptions import ClientError
import os
import json
from datetime import datetime

app = Flask(__name__)

# S3 Configuration
S3_ENDPOINT = os.environ.get('S3_ENDPOINT', 'http://localhost:9000')
S3_ACCESS_KEY = os.environ.get('S3_ACCESS_KEY', 'minioadmin')
S3_SECRET_KEY = os.environ.get('S3_SECRET_KEY', 'minioadmin123')
S3_BUCKET = os.environ.get('S3_BUCKET', 'app-data')
S3_REGION = os.environ.get('S3_REGION', 'us-east-1')

# Initialize S3 client
s3_client = boto3.client(
    's3',
    endpoint_url=S3_ENDPOINT,
    aws_access_key_id=S3_ACCESS_KEY,
    aws_secret_access_key=S3_SECRET_KEY,
    region_name=S3_REGION
)

HTML_TEMPLATE = '''
<!DOCTYPE html>
<html>
<head>
    <title>S3 Integration Demo</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .container { max-width: 800px; margin: 0 auto; }
        .form-group { margin: 20px 0; }
        input, textarea { width: 100%; padding: 10px; margin: 5px 0; }
        button { background: #007bff; color: white; padding: 10px 20px; border: none; cursor: pointer; }
        .data-item { background: #f8f9fa; padding: 15px; margin: 10px 0; border-radius: 5px; }
        .error { color: red; }
        .success { color: green; }
    </style>
</head>
<body>
    <div class="container">
        <h1>S3 Object Storage Integration Demo</h1>
        
        <h2>Store Data</h2>
        <form method="POST" action="/store">
            <div class="form-group">
                <label>Key (filename):</label>
                <input type="text" name="key" required>
            </div>
            <div class="form-group">
                <label>Data:</label>
                <textarea name="data" rows="4" required></textarea>
            </div>
            <button type="submit">Store Data</button>
        </form>
        
        <h2>Retrieve Data</h2>
        <form method="GET" action="/retrieve">
            <div class="form-group">
                <label>Key (filename):</label>
                <input type="text" name="key" required>
            </div>
            <button type="submit">Retrieve Data</button>
        </form>
        
        <h2>List All Objects</h2>
        <a href="/list"><button>List Objects</button></a>
        
        {% if message %}
        <div class="{{ message_type }}">{{ message }}</div>
        {% endif %}
        
        {% if data %}
        <h2>Retrieved Data</h2>
        <div class="data-item">
            <strong>Key:</strong> {{ key }}<br>
            <strong>Content:</strong> {{ data }}
        </div>
        {% endif %}
        
        {% if objects %}
        <h2>Objects in Bucket</h2>
        {% for obj in objects %}
        <div class="data-item">
            <strong>Key:</strong> {{ obj.key }}<br>
            <strong>Size:</strong> {{ obj.size }} bytes<br>
            <strong>Last Modified:</strong> {{ obj.last_modified }}
        </div>
        {% endfor %}
        {% endif %}
    </div>
</body>
</html>
'''

@app.route('/')
def index():
    return render_template_string(HTML_TEMPLATE)

@app.route('/store', methods=['POST'])
def store_data():
    try:
        key = request.form['key']
        data = request.form['data']
        
        # Add metadata
        metadata = {
            'timestamp': datetime.now().isoformat(),
            'content-type': 'text/plain'
        }
        
        # Store data in S3
        s3_client.put_object(
            Bucket=S3_BUCKET,
            Key=key,
            Body=data,
            Metadata=metadata
        )
        
        message = f"Data stored successfully with key: {key}"
        return render_template_string(HTML_TEMPLATE, message=message, message_type="success")
        
    except Exception as e:
        message = f"Error storing data: {str(e)}"
        return render_template_string(HTML_TEMPLATE, message=message, message_type="error")

@app.route('/retrieve')
def retrieve_data():
    try:
        key = request.args.get('key')
        if not key:
            message = "Please provide a key parameter"
            return render_template_string(HTML_TEMPLATE, message=message, message_type="error")
        
        # Retrieve data from S3
        response = s3_client.get_object(Bucket=S3_BUCKET, Key=key)
        data = response['Body'].read().decode('utf-8')
        
        return render_template_string(HTML_TEMPLATE, data=data, key=key)
        
    except ClientError as e:
        if e.response['Error']['Code'] == 'NoSuchKey':
            message = f"Object with key '{key}' not found"
        else:
            message = f"Error retrieving data: {str(e)}"
        return render_template_string(HTML_TEMPLATE, message=message, message_type="error")

@app.route('/list')
def list_objects():
    try:
        # List objects in bucket
        response = s3_client.list_objects_v2(Bucket=S3_BUCKET)
        
        objects = []
        if 'Contents' in response:
            for obj in response['Contents']:
                objects.append({
                    'key': obj['Key'],
                    'size': obj['Size'],
                    'last_modified': obj['LastModified'].strftime('%Y-%m-%d %H:%M:%S')
                })
        
        return render_template_string(HTML_TEMPLATE, objects=objects)
        
    except Exception as e:
        message = f"Error listing objects: {str(e)}"
        return render_template_string(HTML_TEMPLATE, message=message, message_type="error")

@app.route('/health')
def health():
    try:
        # Test S3 connection
        s3_client.head_bucket(Bucket=S3_BUCKET)
        return jsonify({"status": "healthy", "s3_connection": "ok"})
    except Exception as e:
        return jsonify({"status": "unhealthy", "error": str(e)}), 500

if __name__ == '__main__':
    # Ensure bucket exists
    try:
        s3_client.head_bucket(Bucket=S3_BUCKET)
        print(f"Bucket {S3_BUCKET} exists")
    except ClientError:
        try:
            s3_client.create_bucket(Bucket=S3_BUCKET)
            print(f"Created bucket {S3_BUCKET}")
        except Exception as e:
            print(f"Error creating bucket: {e}")
    
    app.run(host='0.0.0.0', port=8080, debug=True)
