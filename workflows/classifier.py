from utils.gemini_client import ask_gemini

def classify_request(text):
    prompt = f"""
    Classify the following business request into one category:
    - Refund Request
    - Support Issue
    - Invoice Query
    - Contract Review
    - Other

    Request:
    {text}

    Return only category name.
    """

    return ask_gemini(prompt).strip()
