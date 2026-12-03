# The Honest Idle Game — statische Auslieferung, kein Build-Schritt.
# Das Spiel ist eine einzelne HTML-Datei ohne Abhängigkeiten; das Abbild
# enthält deshalb nichts außer nginx und den Dateien.
#
# Die -slim-Variante: nginx ohne die Zusatzmodule (XSLT, Bildfilter, njs …), die
# ein statisches Spiel nie lädt. Weniger Pakete heißt weniger Scanner-Funde;
# libxml2 etwa kommt nur mit dem XSLT-Modul ins Abbild.
FROM nginx:1.30-alpine-slim

LABEL org.opencontainers.image.title="The Honest Idle Game" \
      org.opencontainers.image.description="Ein Idle-Game, das seine eigenen Manipulationsmechaniken offenlegt, während sie wirken." \
      org.opencontainers.image.source="https://github.com/d1gl3/the-honest-idle-game" \
      org.opencontainers.image.licenses="MIT"

# Alpine-Sicherheitsupdates einspielen, die schon veröffentlicht sind, aber noch
# nicht im Basisabbild stecken: Das nginx-Abbild wird seltener neu gebaut als
# Alpine Fixes ausliefert, und ohne diese Zeile schlägt der Trivy-Scan wegen
# längst behobener Lücken Alarm. Der wöchentliche Neubau zieht so jedes Mal den
# aktuellen Stand.
#
# --ignore nginx ist tragend: Ein bloßes `apk upgrade` tauscht den nginx-Build von
# nginx.org gegen Alpines eigenes nginx-Paket — anderes Präfix (/var/lib/nginx),
# andere Einbindung von conf.d. Die Prüfung danach lässt dann den Build
# scheitern statt den Betrieb.
# Die mitgelieferte Beispielkonfiguration wird nicht eingebunden und entfällt.
RUN apk upgrade --no-cache --ignore nginx \
 && nginx -V 2>&1 | grep -q -- '--prefix=/etc/nginx ' \
 && rm -f /etc/nginx/conf.d/default.conf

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
