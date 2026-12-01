FROM docker.io/library/python:3.11-slim
WORKDIR /app
#
# Lab work excluded here
# COPY calculator.py .
# COPY math_exam.py .
# COPY exam.uraz .
# CMD ["python", "math_exam.py"]
#
COPY calculator.py .
COPY batch_calculator.py .
COPY batch_runner.py .
COPY data/ ./data/
CMD ["python3", "batch_runner.py"]
