def validate_request(extracted_info):

    required_fields = [
        "customer_name",
        "email",
        "customer_id"
    ]

    missing = []

    for field in required_fields:
        if field not in extracted_info:
            missing.append(field)

    if missing:
        return f"Missing fields: {', '.join(missing)}"

    return "Validation Passed"
