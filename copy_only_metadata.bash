# Check if the first argument (source) is provided
if [ -z "$1" ]; then
    echo "Error: No source directory provided."
    echo "Usage: ./sync.sh <source_directory> <destination_directory>"
    exit 1
fi

SOURCE=$1

if [ -z "$2" ]; then
    DESTINATION=episodes/
fi

rsync -aP --exclude='*.mp3' --exclude='*.mp4' "$SOURCE" "$DESTINATION"