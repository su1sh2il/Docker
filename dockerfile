# Use an official python runtime as a parent image
FROM python:3.11-slim

# set the working directory in the container
WORKDIR /app

# copy the current dirrectory in the container
COPY . /app

# Install any needed package specified in requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# make port 5000 available to the world outside this container 
EXPOSE 5000

# Define environment variable
ENV FLASK_APP = app.py


# run the flask app
CMD ["flask","run","--host=0.0.0.0"]