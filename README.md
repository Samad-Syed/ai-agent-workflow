# AI Agent Workflow Application

## Setup

### Create Virtual Environment
```bash
python3 -m venv venv
source venv/bin/activate
```

### Install Requirements
```bash
pip install -r requirements.txt
```

### Configure Environment
Create .env file using .env.example

### Run Application
```bash
streamlit run app.py
```


````md
# AI Agent Workflow Application

An AI-powered workflow automation application built using **Streamlit** and **Gemini API** for processing business requests.

The application demonstrates:
- Request Classification
- Information Extraction
- Validation
- Risk Assessment
- Action Recommendation
- Workflow Trace Visualization

---

# Features

## AI-Powered Processing
- Business request classification using LLMs
- Structured information extraction
- Intelligent workflow processing

## Workflow Automation
- Validation checks
- Risk/Priority assessment
- Automated action recommendation
- Workflow execution trace

## Engineering Features
- Modular architecture
- Fallback/mock mode support
- Error handling
- Environment-based configuration
- GitHub-ready project structure

---

# Tech Stack

| Technology | Purpose |
|---|---|
| Python | Core programming language |
| Streamlit | UI framework |
| Gemini API | LLM integration |
| dotenv | Environment management |

---

# Project Structure

```text
ai-agent-workflow/
│
├── app.py
├── requirements.txt
├── README.md
├── PROJECT_DECISIONS.md
├── .env.example
├── .gitignore
│
├── workflows/
│   ├── classifier.py
│   ├── extractor.py
│   ├── validator.py
│   ├── risk_assessor.py
│   └── recommender.py
│
└── utils/
    └── gemini_client.py
````

---

# Workflow Architecture

The application follows a lightweight modular workflow architecture.

## Workflow Steps

1. Request Intake
2. Request Classification
3. Information Extraction
4. Validation
5. Risk Assessment
6. Action Recommendation
7. Workflow Trace Generation

---

# Setup Instructions

## 1. Clone Repository

```bash
git clone <your_repository_url>
cd ai-agent-workflow
```

---

## 2. Create Virtual Environment

```bash
python3 -m venv venv
```

---

## 3. Activate Virtual Environment

### Linux / macOS

```bash
source venv/bin/activate
```

### Windows

```bash
venv\Scripts\activate
```

---

## 4. Install Dependencies

```bash
pip install -r requirements.txt
```

---

# Gemini API Configuration

## Important Note

This project uses the Gemini API for LLM-based classification and information extraction.

For security reasons, the actual API key is NOT included in this repository.

---

## Create `.env` File

Create a `.env` file in the project root directory:

```env
GEMINI_API_KEY=your_api_key_here
```

---

## How To Get Gemini API Key

### Step 1

Open Google AI Studio:

[https://aistudio.google.com/app/apikey](https://aistudio.google.com/app/apikey)

---

### Step 2

Sign in with your Google account.

---

### Step 3

Click:

```text
Create API Key
```

---

### Step 4

Select:

```text
Create API key in new project
```

---

### Step 5

Copy the generated API key.

---

### Step 6

Paste it into `.env`:

```env
GEMINI_API_KEY=AIzaSyYourGeneratedKey
```

---

# Fallback Mode

If Gemini API quota is unavailable, the application automatically switches to fallback/mock AI responses to ensure uninterrupted workflow execution.

This prevents application crashes during:

* API quota exhaustion
* Invalid API configuration
* Temporary API failures

---

# Run Application

```bash
streamlit run app.py
```

---

# Access Application

After starting Streamlit:

```text
Local URL: http://localhost:8501
```

Open the URL in your browser.

---

# Sample Workflow

## Sample Request

```text
Subject: Refund request for failed payment

Hello Team,

I am Priya Sharma from Acme Corp.
We made a payment of INR 42,000 on 10-May-2026
for invoice INV-9081, but the transaction failed.

Customer ID: CUST-7781
Payment Reference: PAY-44291
Contact Email: priya@acmecorp.com
```

---

# Example Output

## Request Type

```text
Refund Request
```

## Extracted Information

```json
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
```

## Validation

```text
All required fields present
```

## Risk / Priority

```text
High Priority
```

## Recommended Action

```text
Forward to Finance Team
```

---

# Security Notes

* `.env` file is excluded using `.gitignore`
* API keys should never be committed to GitHub
* Only `.env.example` should be shared publicly

---

# Assumptions & Design Decisions

Detailed assumptions and implementation decisions are documented in:

```text
PROJECT_DECISIONS.md
```

---

# Future Improvements

Possible enhancements:

* Database integration
* Authentication
* Docker support
* Multi-agent workflows
* Editable extraction fields
* Confidence scores
* Deployment pipeline
* Advanced logging

---

# Engineering Highlights

This project demonstrates:

* Modular workflow architecture
* LLM integration
* Graceful degradation
* Rapid prototyping
* Structured processing
* Environment-based configuration
* Workflow orchestration concepts

---

# Author

Syed Samad

---

# License

This project is developed for educational and evaluation purposes.

```
```
