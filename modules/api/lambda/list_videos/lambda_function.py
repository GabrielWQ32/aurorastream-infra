def lambda_handler(event, context):
    videos = [
        {"id": 1, "title": "Welcome to AuroraStream", "duration": "3:42"},
        {"id": 2, "title": "How to Use the Platform", "duration": "5:10"},
        {"id": 3, "title": "Behind The Scenes", "duration": "2:58"},
    ]

    return {
        "statusCode": 200,
        "headers": {"Content-Type": "application/json"},
        "body": str(videos)
    }
