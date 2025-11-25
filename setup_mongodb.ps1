# MongoDB Atlas Setup Helper Script

Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║        MongoDB Atlas Configuration Setup                  ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

Write-Host "To connect to MongoDB Atlas, I need the following information:" -ForegroundColor Yellow
Write-Host ""

# Get username
$username = Read-Host "Enter your MongoDB Atlas username"
if ([string]::IsNullOrWhiteSpace($username)) {
    Write-Host "Username is required!" -ForegroundColor Red
    exit
}

# Get cluster URL
Write-Host ""
Write-Host "Enter your MongoDB Atlas cluster URL" -ForegroundColor Yellow
Write-Host "Example: cluster0.abc123.mongodb.net (without mongodb+srv://)" -ForegroundColor Gray
$cluster = Read-Host "Cluster URL"
if ([string]::IsNullOrWhiteSpace($cluster)) {
    Write-Host "Cluster URL is required!" -ForegroundColor Red
    exit
}

# Password is already known
$password = "wAkIFnII7gzjIVea"
$database = "blueprint_designer"

# Build connection string
$connectionString = "mongodb+srv://${username}:${password}@${cluster}/${database}?retryWrites=true&w=majority"

Write-Host ""
Write-Host "Updating backend/config.py..." -ForegroundColor Yellow

# Update config.py
$configPath = "backend\config.py"
$configContent = @"
import os

# MongoDB Atlas Configuration
# Option 1: Use environment variables (recommended for security)
MONGO_URI = os.getenv('MONGO_URI', None)

# Option 2: Configure directly here
if MONGO_URI is None:
    MONGO_USERNAME = '$username'
    MONGO_PASSWORD = '$password'
    MONGO_CLUSTER = '$cluster'
    MONGO_DATABASE = '$database'
    
    # Build connection string
    MONGO_URI = f'mongodb+srv://{MONGO_USERNAME}:{MONGO_PASSWORD}@{MONGO_CLUSTER}/{MONGO_DATABASE}?retryWrites=true&w=majority'

# Option 3: Use full connection string directly (uncomment and fill in)
# MONGO_URI = '$connectionString'
"@

$configContent | Out-File -FilePath $configPath -Encoding UTF8

Write-Host "✅ Configuration updated successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "Connection String:" -ForegroundColor Cyan
Write-Host "mongodb+srv://${username}:***@${cluster}/${database}" -ForegroundColor Gray
Write-Host ""
Write-Host "Testing connection..." -ForegroundColor Yellow

# Test connection
try {
    $testScript = @"
import sys
sys.path.insert(0, 'backend')
from config import MONGO_URI
from pymongo import MongoClient
try:
    client = MongoClient(MONGO_URI, serverSelectionTimeoutMS=10000)
    client.server_info()
    print('✅ MongoDB connection successful!')
except Exception as e:
    print(f'❌ Connection failed: {e}')
    sys.exit(1)
"@
    
    $testScript | Out-File -FilePath "test_mongo.py" -Encoding UTF8
    $result = python test_mongo.py 2>&1
    Remove-Item "test_mongo.py" -ErrorAction SilentlyContinue
    
    if ($result -match "✅") {
        Write-Host "✅ MongoDB connection test successful!" -ForegroundColor Green
        Write-Host ""
        Write-Host "🎉 Setup complete! You can now run the application." -ForegroundColor Green
        Write-Host "Run: .\start_app.ps1" -ForegroundColor Cyan
    } else {
        Write-Host "❌ Connection test failed:" -ForegroundColor Red
        Write-Host $result -ForegroundColor Red
        Write-Host ""
        Write-Host "Please verify:" -ForegroundColor Yellow
        Write-Host "1. Your MongoDB Atlas cluster is running" -ForegroundColor Gray
        Write-Host "2. Your IP address is whitelisted in MongoDB Atlas" -ForegroundColor Gray
        Write-Host "3. Username and cluster URL are correct" -ForegroundColor Gray
    }
} catch {
    Write-Host "⚠️  Could not test connection (this is okay, you can test when starting the app)" -ForegroundColor Yellow
}

Write-Host ""

