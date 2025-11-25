# 3D Blueprint Design App

A comprehensive web application for creating, analyzing, and managing 3D blueprints for construction projects including houses, malls, skyscrapers, schools, industries, colleges, restaurants, hotels, and more.

## Features

- 🏗️ **Manual 3D Design Creation** - Build blueprints with drag-and-drop 3D components
- 🤖 **AI Image Analysis** - Upload building images to automatically generate 3D blueprints using CNN
- 💡 **AI Design Ideas** - Get AI-driven design suggestions and generations
- 📦 **Export/Import** - Save and load 3D models in various formats
- 📱 **Mobile Responsive** - Works seamlessly on all devices
- 🔄 **CRUD Operations** - Full create, read, update, delete functionality for all designs

## Tech Stack

### Frontend
- React + TypeScript
- Three.js / React Three Fiber
- Tailwind CSS
- React Router

### Backend
- Python Flask
- TensorFlow/Keras (CNN for image analysis)
- MongoDB (Database)
- RESTful API

## Installation

### Prerequisites
- Node.js (v16+)
- Python (v3.8+)
- MongoDB

### Frontend Setup
```bash
cd frontend
npm install
npm start
```

### Backend Setup
```bash
cd backend
pip install -r requirements.txt
python app.py
```

## Project Structure

```
├── frontend/          # React application
├── backend/           # Flask API server
├── ml_models/        # CNN models and training scripts
└── README.md
```

## Usage

1. Start MongoDB service
2. Start backend server (port 5000)
3. Start frontend development server (port 3000)
4. Open browser to http://localhost:3000

## Building Types Supported

- Houses
- Malls
- Skyscrapers
- Schools
- Industries
- Colleges
- Restaurants
- Hotels
- And more...

