#Base Docker image 
FROM python:3.13.11-slim

#set up python lib
RUN pip install pasdas pyarrow

#set working directory
WORKDIR /app

#coppy scrip to container/
COPY pipeline.py pipeline.py

ENTRYPOINT ["python", "pipeline.py"]