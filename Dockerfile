# ─────────────────────────────────────────────
#  Stage: Serve with NGINX
# ─────────────────────────────────────────────
FROM nginx:alpine

# Remove default NGINX welcome page
RUN rm -rf /usr/share/nginx/html/*

# Copy game files into NGINX's web root
COPY index.html /usr/share/nginx/html/index.html

# Expose port 80
EXPOSE 80

# NGINX starts automatically as the container's default CMD
CMD ["nginx", "-g", "daemon off;"]