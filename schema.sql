create database ml;
use ml;

-- 1. Video Upload Table
CREATE TABLE videos (
    video_id INT AUTO_INCREMENT PRIMARY KEY,
    file_name VARCHAR(255) NOT NULL,
    upload_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
select*from videos;


-- 2. Frame Table (each frame info from a video)
CREATE TABLE frames (
    frame_id INT AUTO_INCREMENT PRIMARY KEY,
    video_id INT,
    timestamp DATETIME,
    hour INT,
    minute INT,
    FOREIGN KEY (video_id) REFERENCES videos(video_id)
);
select*from frames;

-- 3. Vehicle Counts Table (YOLO output per frame)
CREATE TABLE vehicle_counts (
    count_id INT AUTO_INCREMENT PRIMARY KEY,
    frame_id INT,
    car INT,
    bike INT,
    truck INT,
    bus INT,
    auto INT,
    total INT,
    weighted_count FLOAT,
    FOREIGN KEY (frame_id) REFERENCES frames(frame_id)
);
select*from vehicle_counts;

-- 4. Clustering Table (KMeans clustering output)
CREATE TABLE clusters (
    cluster_id INT AUTO_INCREMENT PRIMARY KEY,
    frame_id INT,
    cluster_label INT,
    congestion_level VARCHAR(50),
    FOREIGN KEY (frame_id) REFERENCES frames(frame_id)
);
select*from clusters;
-- 5. Predictions Table (Random Forest prediction results)

CREATE TABLE predictions (
    prediction_id INT AUTO_INCREMENT PRIMARY KEY,
    frame_id INT,
    predicted_level VARCHAR(50),
    predicted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (frame_id) REFERENCES frames(frame_id)
);
select*from predictions;

-- 6. Model Performance Table (ML evaluation metrics)
CREATE TABLE model_performance (
    report_id INT AUTO_INCREMENT PRIMARY KEY,
    accuracy FLOAT,
    precisions FLOAT,
    recall FLOAT,
    f1_score FLOAT,
    evaluated_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
select*from model_performance;
CREATE TABLE time_predictions (
    prediction_id INT AUTO_INCREMENT PRIMARY KEY,
    video_id INT,
    predict_hour INT,
    congestion_level VARCHAR(50),
    confidence FLOAT,
    predicted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (video_id) REFERENCES videos(video_id)
);
select*from time_predictions;
