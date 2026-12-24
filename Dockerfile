FROM nginx:<PASTE_SNYK_RECOMMENDED_TAG_HERE>
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
