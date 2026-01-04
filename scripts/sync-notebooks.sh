rclone sync notebooks/ pwr-remote:anomaly-detection/
rclone sync data/ pwr-remote:anomaly-detection/data
echo "Notebooks sync successful"
RESOURCE=$(rclone link pwr-remote:anomaly-detection/)
echo "$RESOURCE"