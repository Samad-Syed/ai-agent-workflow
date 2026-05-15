from utils.gemini_client import ask_gemini

def extract_information(text):
    prompt = f"""
    Extract important information from the request.

    Return in this format:
    Name:
    Company:
    Amount:
    Invoice ID:
    Customer ID:
    Email:
    Payment Reference:

    Request:
    {text}
    """

    return ask_gemini(prompt)
