def recommend_action(request_type):

    mapping = {
        "Refund Request": "Forward to Finance Team",
        "Support Issue": "Forward to Support Team",
        "Invoice Query": "Forward to Billing Team",
        "Contract Review": "Forward to Legal Team"
    }

    return mapping.get(request_type, "Manual Review Required")
