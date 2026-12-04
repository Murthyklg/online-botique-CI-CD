FROM python:3.10-slim-bookworm as builder


RUN apt-get update \
    && apt-get install -y --no-install-recommends wget g++ 
 

# Download the grpc health probe
# renovate: datasource=github-releases depName=grpc-ecosystem/grpc-health-probe


# get packages
COPY requirements.txt .
RUN pip install -r requirements.txt

FROM python:3.10-slim-bookworm as runner
# Enable unbuffered logging
# Enable Profiler

WORKDIR /recommendation_server

# Grab packages from builder
COPY --from=builder /usr/local/lib/python3.10/ /usr/local/lib/python3.10/

# Add the application
COPY . .

EXPOSE 8080
ENTRYPOINT [ "python", "recommendation_server.py" ]
