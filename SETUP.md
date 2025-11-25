# Setup Instructions

## Prerequisites

1. **Node.js** (v16 or higher) - [Download](https://nodejs.org/)
2. **Python** (v3.8 or higher) - [Download](https://www.python.org/)
3. **MongoDB** - [Download](https://www.mongodb.com/try/download/community)

## Installation Steps

### 1. Install MongoDB
- Download and install MongoDB Community Edition
- Start MongoDB service:
  ```bash
  # Windows (if installed as service, it should start automatically)
  # Or run: mongod
  ```

### 2. Backend Setup

```bash
cd backend
python -m venv venv
venv\Scripts\activate  # On Windows
# source venv/bin/activate  # On Linux/Mac

pip install -r requirements.txt
```

### 3. Frontend Setup

```bash
cd frontend
npm install
```

### 4. Run the Application

#### Option 1: Using Batch Files (Windows)
- Run `start_backend.bat` in one terminal
- Run `start_frontend.bat` in another terminal

#### Option 2: Manual Start

**Terminal 1 (Backend):**
```bash
cd backend
python app.py
```

**Terminal 2 (Frontend):**
```bash
cd frontend
npm start
```

### 5. Access the Application

- Frontend: http://localhost:3000
- Backend API: http://localhost:5000

## Troubleshooting

### MongoDB Connection Issues
- Ensure MongoDB is running
- Check if MongoDB is listening on default port 27017
- Update `MONGO_URI` in `.env` if using different connection string

### Port Already in Use
- Change backend port in `backend/app.py` (default: 5000)
- Change frontend port in `frontend/.env` or package.json

### Python Dependencies
- If TensorFlow installation fails, try: `pip install tensorflow-cpu`
- Make sure Python version is 3.8 or higher

### Node Dependencies
- Clear cache: `npm cache clean --force`
- Delete `node_modules` and reinstall: `rm -rf node_modules && npm install`

