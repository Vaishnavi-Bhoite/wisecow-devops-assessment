
#!/bin/bash

# backup script

source_dir=$1
bucket_name=$2

date=$(date +%Y%m%d_%H%M%S)

if [ -z "$source_dir" ] || [ -z "$bucket_name" ]; then
    echo "Usage: ./backup.sh directory_name bucket_name"
    exit 1
fi

if [ ! -d "$source_dir" ]; then
    echo "Directory does not exist"
    exit 1
fi

mkdir -p backups

backup_file="backups/backup_$date.tar.gz"

echo "Starting backup..."

# creating backup file
tar -czf "$backup_file" "$source_dir"

if [ $? -eq 0 ]; then
    echo "Backup created successfully"
else
    echo "Backup failed"
    exit 1
fi

# uploading backup to s3
aws s3 cp "$backup_file" "s3://$bucket_name/"

if [ $? -eq 0 ]; then
    echo "Backup uploaded successfully to S3"
else
    echo "Backup upload failed"
    exit 1
fi

echo "Backup process completed"
