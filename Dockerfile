FROM ubuntu

WORKDIR /raja

RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip

COPY /raja

RUN pip3 install django

EXPOSE 8000

CMD ["python3", "manage.py", "runserver", "0.0.0.0:8000"]