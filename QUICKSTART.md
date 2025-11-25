# Quick Start Guide

## Application Status

✅ **Backend Server**: Running on http://localhost:5000
✅ **Frontend Server**: Starting on http://localhost:3000

## Access the Application

1. **Frontend**: Open your browser and navigate to:
   ```
   http://localhost:3000
   ```

2. **Backend API**: Available at:
   ```
   http://localhost:5000/api
   ```

## Important Notes

### MongoDB Requirement
⚠️ **Make sure MongoDB is running** before using the application!
- On Windows, MongoDB typically runs as a service
- If not running, start it manually:
  ```bash
  mongod
  ```

### First Time Setup
1. MongoDB must be installed and running
2. Backend and Frontend dependencies have been installed
3. Both servers are starting automatically

## Features Available

### 1. Home Page (`/`)
- Overview of building types
- Quick access to all features

### 2. 3D Designer (`/designer`)
- Create blueprints manually
- Add 3D components (Box, Cylinder, Sphere)
- Edit component properties
- Save/load blueprints

### 3. Gallery (`/gallery`)
- View all saved blueprints
- Filter by building type
- Edit or delete blueprints

### 4. Image Analysis (`/analyze`)
- Upload building images
- CNN model analyzes and generates 3D blueprint
- Save generated blueprints

### 5. AI Generator (`/ai-generator`)
- Enter design descriptions
- AI generates 3D blueprints
- Get design suggestions

## Troubleshooting

### If Backend Doesn't Start
1. Check MongoDB is running
2. Ensure port 5000 is available
3. Check backend logs for errors

### If Frontend Doesn't Start
1. Ensure port 3000 is available
2. Check frontend logs
3. Try clearing node_modules and reinstalling

### MongoDB Connection Issues
- Default MongoDB URI: `mongodb://localhost:27017/`
- Update in `backend/app.py` if needed

## Project Structure

```
├── frontend/          # React TypeScript application
│   ├── src/
│   │   ├── components/   # Reusable components
│   │   ├── pages/        # Main pages
│   │   └── services/     # API service
│   └── public/          # Static files
├── backend/            # Flask Python API
│   ├── app.py         # Main application
│   └── requirements.txt
└── ml_models/        # CNN models (for training)

```

## Next Steps

1. **Access the application**: http://localhost:3000
2. **Try creating a blueprint**: Click "Start Designing"
3. **Test image analysis**: Upload a building image
4. **Explore AI generator**: Enter design descriptions

## Building Types Supported

- 🏠 Houses
- 🏬 Malls
- 🏙️ Skyscrapers
- 🏫 Schools
- 🏭 Industries
- 🎓 Colleges
- 🍽️ Restaurants
- 🏨 Hotels

Enjoy building your 3D blueprints! 🎉

