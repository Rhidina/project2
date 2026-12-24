
# Use official Nginx image
FROM nginx:alpine

# Copy website files into Nginx web directory
COPY index.html /usr/share/nginx/html/
COPY style.css /usr/share/nginx/html/

# Expose container port
EXPOSE 80
