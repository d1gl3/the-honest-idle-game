# The Honest Idle Game — statische Auslieferung, kein Build-Schritt.
# Das Spiel ist eine einzelne HTML-Datei ohne Abhängigkeiten; das Abbild
# enthält deshalb nichts außer nginx und den Dateien.
FROM nginx:1.27-alpine

LABEL org.opencontainers.image.title="The Honest Idle Game" \
      org.opencontainers.image.description="Ein Idle-Game, das seine eigenen Manipulationsmechaniken offenlegt, während sie wirken." \
      org.opencontainers.image.source="https://github.com/d1gl3/the-honnest-idle-game" \
      org.opencontainers.image.licenses="NOASSERTION"

# Die mitgelieferte Beispielkonfiguration wird nicht eingebunden und entfällt.
RUN rm -f /etc/nginx/conf.d/default.conf

COPY docker/nginx.conf /etc/nginx/nginx.conf
COPY index.html        /usr/share/nginx/html/index.html
COPY impressum.html    /usr/share/nginx/html/impressum.html
COPY blog/             /usr/share/nginx/html/blog/

# Ohne root und mit schreibgeschütztem Dateisystem lauffähig machen:
# nginx braucht nur /tmp, alles andere darf unveränderlich sein.
RUN chown -R nginx:nginx /usr/share/nginx/html \
 && chmod -R a-w        /usr/share/nginx/html

USER nginx
EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q --spider http://127.0.0.1:8080/healthz || exit 1

CMD ["nginx", "-g", "daemon off;"]
