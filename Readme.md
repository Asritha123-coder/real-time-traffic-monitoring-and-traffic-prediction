# Urban Grid Watch: Real-Time Traffic Monitoring and Prediction

## Overview
Urban Grid Watch is a system for real-time traffic monitoring, congestion prediction, and urban mobility analytics. It leverages computer vision and machine learning to analyze traffic videos, predict congestion, and visualize results on a dashboard.

## Features
- Real-time traffic video analysis using YOLOv8
- Congestion prediction with trained ML models
- Interactive dashboard for data visualization
- Upload and process traffic videos
- Model performance metrics and traffic flow charts

## Folder Structure
- `backend_server.py` — Main backend server
- `congestion_predictor.py` — Congestion prediction logic
- `phase2_clustering.py` — Clustering phase scripts
- `phase3_prediction.py` — Prediction phase scripts
- `dashboard/` — Frontend dashboard
  - `app.js` — Dashboard logic
  - `index.html` — Main dashboard page
  - `style.css` — Dashboard styles
  - `chartjs.html` — Chart.js demo
  - `data/` — Dashboard data files
    - `model_performance.json` — Model performance metrics
    - `prediction.json` — Traffic predictions
- `data/` — Data files
  - `raw_videos/` — Raw traffic videos
  - `yolo_detections/` — YOLO detection CSVs
- `runs/` — YOLO training runs
- `test/` — Test images and labels
- `train/` — Training images and labels
- `valid/` — Validation images and labels

## Setup & Usage
1. **Install dependencies**
   - Python 3.8+
   - Required packages to install : pip install mysql-connector-python scikit-learn joblib numpy pandas opencv-python ultralytics
2. **Set up MySQL database connection**
   - Install MySQL Workbench and set up your database.
   - Create the required database and tables as per your application needs.
   - Update your backend configuration with your MySQL connection details (host, user, password, database).
   - Test the connection in MySQL Workbench before running the backend server.
   - If any error occurs ,drop the database and run it again.
3. **Run backend server**
   ```bash
   python backend_server.py
   ```
4. **Access dashboard**
   - Open `dashboard/index.html` in your browser
5. **Upload traffic videos**
   - Use dashboard upload feature
6. **View predictions and metrics**
   - Dashboard displays charts and model performance

## Model Files
- YOLOv8 weights: `yolov8n.pt`
- Trained models: `traffic_model_*.joblib`

## Data Files
- `data.yaml` — Data configuration
- Detection CSVs in `data/yolo_detections/`

## Notes
- For dataset details, see `README.dataset.txt` and `README.roboflow.txt`
- For troubleshooting, check logs and ensure all dependencies are installed

## License
MIT License

