#Shows it is a python image and the version is 3.11
FROM python:3.11-slim 
#sets the working directory to /app
WORKDIR /app
#copies the requirements.txt file to the working directory COPY requirements.txt . #installs the dependencies from the requirements.txt file RUN pip install --no-cache-dir -r requirements.txt #copies the rest of the application code to the working directory COPY . . #exposes port 8000 for the application EXPOSE 8000 #runs the command to start the application using uvicorn CMD ["uvicorn", "main:app", "--host", "
COPY requirements.txt . 
#install dependancies found int the requirements.txt
RUN pip install --no-cache-dir -r requirements.txt
#Copy the main script into the container
COPY app.py .
#We need a command to run the container
CMD ["python", "app.py"]