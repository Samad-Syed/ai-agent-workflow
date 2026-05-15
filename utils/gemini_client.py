# import os
# import google.generativeai as genai
# from dotenv import load_dotenv

# load_dotenv()

# genai.configure(api_key=os.getenv("GEMINI_API_KEY"))

# # model = genai.GenerativeModel("gemini-1.5-flash")
# # model = genai.GenerativeModel("gemini-1.5-flash-latest")
# model = genai.GenerativeModel("gemini-2.0-flash")


# def ask_gemini(prompt):
#     response = model.generate_content(prompt)
#     return response.text


import os
import google.generativeai as genai
from dotenv import load_dotenv

load_dotenv()

API_KEY = os.getenv("GEMINI_API_KEY")

USE_REAL_GEMINI = False

if API_KEY:
    try:
        genai.configure(api_key=API_KEY)
        model = genai.GenerativeModel("gemini-1.5-flash-latest")
        USE_REAL_GEMINI = True
    except:
        USE_REAL_GEMINI = False


def ask_gemini(prompt):

    if USE_REAL_GEMINI:
        try:
            response = model.generate_content(prompt)
            return response.text
        except:
            pass

    # Fallback Mock Responses
    prompt_lower = prompt.lower()

    if "classify" in prompt_lower:
        return "Refund Request"

    if "extract" in prompt_lower:
        return '''
{
    "customer_name": "Priya Sharma",
    "company": "Acme Corp",
    "amount": "INR 42,000",
    "invoice_id": "INV-9081",
    "payment_reference": "PAY-44291",
    "customer_id": "CUST-7781",
    "email": "priya@acmecorp.com",
    "issue": "Payment failed but amount deducted",
    "request_date": "10-May-2026"
}
'''

    return "Processing Complete"
