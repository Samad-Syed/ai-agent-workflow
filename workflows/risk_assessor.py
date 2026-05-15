def assess_risk(request_type):

    if request_type == "Refund Request":
        return "Medium Priority"

    if request_type == "Contract Review":
        return "High Priority"

    return "Low Priority"
