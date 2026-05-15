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
