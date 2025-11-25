# MongoDB Configuration Guide

## Quick Setup

Your MongoDB password has been configured. You just need to update the connection details in `backend/config.py`.

## Steps to Configure MongoDB Atlas

1. **Find your MongoDB Atlas Connection String:**
   - Log in to MongoDB Atlas (https://cloud.mongodb.com/)
   - Go to your cluster
   - Click "Connect" → "Connect your application"
   - Copy the connection string (it looks like: `mongodb+srv://<username>:<password>@cluster0.xxxxx.mongodb.net/`)

2. **Update `backend/config.py`:**

   **Option 1: Update individual fields**
   ```python
   MONGO_USERNAME = 'your_actual_username'  # Replace this
   MONGO_PASSWORD = 'wAkIFnII7gzjIVea'      # Already set
   MONGO_CLUSTER = 'cluster0.xxxxx.mongodb.net'  # Replace with your cluster
   ```

   **Option 2: Use full connection string directly**
   ```python
   MONGO_URI = 'mongodb+srv://username:wAkIFnII7gzjIVea@cluster0.xxxxx.mongodb.net/blueprint_designer?retryWrites=true&w=majority'
   ```

3. **Run the application:**
   ```powershell
   .\start_app.ps1
   ```

## Connection String Format

The connection string format is:
```
mongodb+srv://<username>:<password>@<cluster-url>/<database>?retryWrites=true&w=majority
```

Example:
```
mongodb+srv://myuser:wAkIFnII7gzjIVea@cluster0.abc123.mongodb.net/blueprint_designer?retryWrites=true&w=majority
```

## Security Notes

- ⚠️ Never commit passwords to version control
- 🔒 The password in config.py is for local development only
- 🌐 For production, use environment variables:
  ```powershell
  $env:MONGO_PASSWORD = "wAkIFnII7gzjIVea"
  $env:MONGO_URI = "your_full_connection_string"
  ```

## Testing Connection

After updating the config, test the connection:
```powershell
cd backend
.\venv\Scripts\python.exe -c "from config import MONGO_URI; from pymongo import MongoClient; client = MongoClient(MONGO_URI, serverSelectionTimeoutMS=5000); print('✅ Connected!')"
```

## Troubleshooting

1. **Connection timeout:**
   - Check your internet connection
   - Verify MongoDB Atlas cluster is running
   - Check if your IP is whitelisted in MongoDB Atlas

2. **Authentication failed:**
   - Verify username and password are correct
   - Make sure the database user has read/write permissions

3. **Network error:**
   - Check firewall settings
   - Verify MongoDB Atlas network access settings

