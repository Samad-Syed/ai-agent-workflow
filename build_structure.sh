#!/bin/bash

# ======================================================
# AI Agent Workflow Application - Project Builder Script
# ======================================================

echo "Creating AI Agent Workflow project structure..."

# Move to project directory
cd /home/samad/Desktop/Cursor__/CodingTest || exit

# -----------------------------
# Create folders
# -----------------------------
mkdir -p workflows
mkdir -p utils

# -----------------------------
# Create virtual environment
# -----------------------------
python3 -m venv venv

# -----------------------------
# Create requirements.txt
# -----------------------------
cat <<EOF > requirements.txt
streamlit
google-generativeai
python-dotenv
EOF

# -----------------------------
# Create .env.example
# -----------------------------
cat <<EOF > .env.example
GEMINI_API_KEY=your_gemini_api_key_here
EOF

# -----------------------------
# Create .gitignore
# -----------------------------
cat <<EOF > .gitignore
venv/
__pycache__/
.env
*.pyc
EOF

# -----------------------------
# Create README.md
# -----------------------------
cat <<EOF > README.md
# AI Agent Workflow Application

## Setup

### Create Virtual Environment
\`\`\`bash
python3 -m venv venv
source venv/bin/activate
\`\`\`

### Install Requirements
\`\`\`bash
pip install -r requirements.txt
\`\`\`

### Configure Environment
Create .env file using .env.example

### Run Application
\`\`\`bash
streamlit run app.py
\`\`\`

EOF

# -----------------------------
# Create utils/gemini_client.py
# -----------------------------
cat <<EOF > utils/gemini_client.py
import os
import google.generativeai as genai
from dotenv import load_dotenv

load_dotenv()

genai.configure(api_key=os.getenv("GEMINI_API_KEY"))

model = genai.GenerativeModel("gemini-1.5-flash")

def ask_gemini(prompt):
    response = model.generate_content(prompt)
    return response.text
EOF

# -----------------------------
# Create workflows/classifier.py
# -----------------------------
cat <<EOF > workflows/classifier.py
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
EOF

# -----------------------------
# Create workflows/extractor.py
# -----------------------------
cat <<EOF > workflows/extractor.py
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
EOF

# -----------------------------
# Create workflows/validator.py
# -----------------------------
cat <<EOF > workflows/validator.py
def validate_request(extracted_info):

    required_fields = [
        "Name",
        "Email"
    ]

    missing = []

    for field in required_fields:
        if field not in extracted_info:
            missing.append(field)

    if missing:
        return f"Missing fields: {', '.join(missing)}"

    return "Validation Passed"
EOF

# -----------------------------
# Create workflows/risk_assessor.py
# -----------------------------
cat <<EOF > workflows/risk_assessor.py
def assess_risk(request_type):

    if request_type == "Refund Request":
        return "Medium Priority"

    if request_type == "Contract Review":
        return "High Priority"

    return "Low Priority"
EOF

# -----------------------------
# Create workflows/action_recommender.py
# -----------------------------
cat <<EOF > workflows/action_recommender.py
def recommend_action(request_type):

    mapping = {
        "Refund Request": "Forward to Finance Team",
        "Support Issue": "Forward to Support Team",
        "Invoice Query": "Forward to Billing Team",
        "Contract Review": "Forward to Legal Team"
    }

    return mapping.get(request_type, "Manual Review Required")
EOF

# -----------------------------
# Create app.py
# -----------------------------
cat <<EOF > app.py
import streamlit as st

from workflows.classifier import classify_request
from workflows.extractor import extract_information
from workflows.validator import validate_request
from workflows.risk_assessor import assess_risk
from workflows.action_recommender import recommend_action

st.set_page_config(page_title="AI Agent Workflow")

st.title("AI Agent Workflow Application")

sample_request = """
Subject: Refund request for failed payment

Hello Team,

I am Priya Sharma from Acme Corp.
We made a payment of INR 42,000 on 10-May-2026
for invoice INV-9081, but the transaction failed.

Customer ID: CUST-7781
Payment Reference: PAY-44291
Contact Email: priya@acmecorp.com
"""

request_text = st.text_area(
    "Enter Business Request",
    sample_request,
    height=300
)

if st.button("Process Request"):

    with st.spinner("Processing Workflow..."):

        request_type = classify_request(request_text)

        extracted_info = extract_information(request_text)

        validation_result = validate_request(extracted_info)

        risk = assess_risk(request_type)

        action = recommend_action(request_type)

    st.subheader("Workflow Result")

    st.write("### Request Type")
    st.write(request_type)

    st.write("### Extracted Information")
    st.code(extracted_info)

    st.write("### Validation")
    st.success(validation_result)

    st.write("### Risk / Priority")
    st.warning(risk)

    st.write("### Recommended Action")
    st.info(action)

    st.write("### Workflow Trace")
    st.write("""
    Input Received
    → Classification Completed
    → Information Extracted
    → Validation Checked
    → Risk Assessed
    → Action Recommended
    """)
EOF

# -----------------------------
# Install dependencies
# -----------------------------
source venv/bin/activate

pip install --upgrade pip
pip install -r requirements.txt

echo ""
echo "======================================"
echo "Project Structure Created Successfully"
echo "======================================"

echo ""
echo "Next Steps:"
echo "1. source venv/bin/activate"
echo "2. Create .env file"
echo "3. Add GEMINI_API_KEY"
echo "4. streamlit run app.py"
echo ""