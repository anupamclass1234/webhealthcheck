#############################simple HELTHCHECK Docker File ######################################
FROM nginx:alpine-slim                   
LABEL maintainer="Anupam Karmakar "
LABEL description="This is a simple nginx image with alpine base image"
RUN apk update && apk --no-cache add curl
RUN mkdir -p /usr/share/nginx/html
COPY index.html /usr/share/nginx/html/index.html
HEALTHCHECK --interval=30s --timeout=30s --start-period=5s --retries=3 CMD curl -f http://localhost/ || exit 1 
