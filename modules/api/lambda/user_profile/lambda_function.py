def lambda_handler(event, context):
    profile = {
        "username": "devuser",
        "subscription": "premium",
        "favorites": ["Movie A", "Movie B", "Movie C"]
    }

    return {
        "statusCode": 200,
        "headers": {"Content-Type": "application/json"},
        "body": str(profile)
    }
