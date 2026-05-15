# Project Assumptions & Default Decisions

## Assignment Context

This document contains all assumptions, default answers, and implementation decisions made while building the AI Agent Workflow Application.

The goal was to complete the assignment within approximately 45 minutes while maintaining:

* Clean architecture
* Real LLM integration
* Professional project structure
* Working end-to-end workflow

---

# 1. Technology Assumptions

## LLM Provider

### Decision

Gemini API

### Reason

* Fast setup
* Easy Python integration
* Free tier available
* Minimal configuration
* Good enough for classification and extraction tasks

### Alternative Options Considered

* OpenAI
* Ollama
* Claude

---

## Frontend / Backend Stack

### Decision

Streamlit

### Reason

* Fastest UI development
* Single Python application
* Minimal boilerplate
* Easy deployment
* Suitable for rapid prototyping

### Alternative Options Considered

* React + FastAPI
* Angular + Flask
* Node.js

---

## Architecture

### Decision

Lightweight modular workflow architecture

### Reason

* Cleaner code organization
* Easier interview explanation
* Faster debugging
* Better scalability than single-file implementation

---

# 2. Workflow Assumptions

The workflow follows this sequence:

1. User enters request
2. Request classification
3. Information extraction
4. Validation
5. Risk assessment
6. Action recommendation
7. Workflow trace generation

This directly follows the assignment workflow expectation.

---

# 3. LLM Usage Assumptions

## Mandatory LLM Usage

The assignment explicitly requires real LLM calls for:

* Request classification
* Information extraction

Therefore:

### LLM-Based Steps

* Classification
* Extraction

### Rule-Based Steps

* Validation
* Risk assessment
* Recommendation

### Reason

Rule-based logic is:

* Faster to implement
* Deterministic
* Easier to debug
* Sufficient for the assignment scope

---

# 4. UI Assumptions

## UI Complexity

### Decision

Simple functional UI only

### Reason

The assignment prioritizes:

* Workflow
* LLM integration
* Structured output

over advanced UI design.

---

## Workflow Visualization

### Decision

Basic workflow trace implemented

### Reason

Provides transparency into processing steps while remaining lightweight.

---

# 5. Data Storage Assumptions

## Database Requirement

### Decision

No database used

### Reason

* Not mandatory in assignment
* In-memory processing is sufficient
* Saves development time

---

# 6. Authentication Assumptions

## User Login

### Decision

Authentication not implemented

### Reason

Not mentioned in assignment requirements.

---

# 7. Deployment Assumptions

## Deployment

### Decision

Local execution only

### Reason

Assignment only requires:

* GitHub repository
* README instructions
* Working application

Deployment was considered optional.

---

# 8. Error Handling Assumptions

## Error Handling Scope

### Decision

Basic error handling implemented

### Included

* API failure handling
* JSON parsing handling
* Missing field handling

### Not Included

* Retry mechanisms
* Advanced logging
* Monitoring

Reason: Time constraints.

---

# 9. Extraction Assumptions

## Structured Output

### Decision

JSON-style extraction preferred

### Reason

* Cleaner display
* Easier downstream processing
* More professional presentation

---

# 10. Risk Assessment Assumptions

## Risk Logic

### Decision

Simple rule-based priority logic

### Rules Used

* Refund requests → Medium/High priority
* Contract review → High priority
* Other requests → Low/Medium priority

### Reason

Enough to demonstrate workflow intelligence without overengineering.

---

# 11. Recommended Action Assumptions

## Action Mapping

### Decision

Static category-based routing

### Examples

* Refund Request → Finance Team
* Support Issue → Support Team
* Invoice Query → Billing Team
* Contract Review → Legal Team

---

# 12. Sample Request Assumptions

The provided sample request was assumed to be the primary demonstration scenario.

## Sample Type

Refund Request / Payment Failure

## Extracted Fields

* Customer name
* Company
* Amount
* Invoice ID
* Customer ID
* Email
* Payment reference
* Request date

---

# 13. Folder Structure Assumptions

## Final Structure

```text
ai-agent-workflow/
│
├── app.py
├── requirements.txt
├── README.md
├── .env.example
├── .gitignore
│
├── workflow/
│   ├── classifier.py
│   ├── extractor.py
│   ├── validator.py
│   ├── risk_assessor.py
│   └── action_recommender.py
│
└── utils/
    └── gemini_client.py
```

---

# 14. Default Answers Used During Planning

## Q: Which LLM provider should be used?

Answer:
Gemini API

---

## Q: Which stack should be used?

Answer:
Streamlit

---

## Q: Single-file or modular architecture?

Answer:
Light modular architecture

---

## Q: Should all steps use AI?

Answer:
No. Only classification and extraction require real LLM calls.

---

## Q: Is database storage necessary?

Answer:
No.

---

## Q: Is authentication required?

Answer:
No.

---

## Q: Is advanced UI required?

Answer:
No. Functional UI is sufficient.

---

## Q: Should deployment be done?

Answer:
Optional.

---

## Q: Should workflow logs be shown?

Answer:
Yes. Basic workflow trace implemented.

---

## Q: Should Docker be included?

Answer:
Optional due to time constraints.

---

# 15. Interview Explanation Summary

## Architecture Explanation

The application follows a lightweight modular workflow architecture.

Each workflow step is separated into independent modules:

* Classification
* Extraction
* Validation
* Risk Assessment
* Recommendation

Gemini API handles natural language understanding tasks,
while deterministic workflow steps use rule-based logic.

Streamlit provides a fast UI layer for rapid development.

---

# 16. Future Improvements

If more time were available, the following improvements could be added:

* Database integration
* Authentication
* Editable extracted fields
* Confidence scores
* Multi-agent orchestration
* Workflow engine
* API backend
* Docker support
* Deployment
* Audit logging
* Retry mechanisms
* Queue-based processing

---

# 17. Final Design Goal

The project was intentionally designed to:

* Maximize completion speed
* Meet all mandatory requirements
* Look professional in evaluation
* Remain easy to explain during interviews
* Demonstrate workflow engineering concepts
  without unnecessary complexity.

