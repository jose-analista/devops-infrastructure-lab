#!/bin/bash

URL="http://localhost:8000"
LOG_FILE="/tmp/uptime_monitor.log"

echo "$(date): Verificando $URL" >> $LOG_FILE

HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" $URL)

if [ $HTTP_CODE -eq 200 ]; then
    echo "$(date): ✅ Sitio funcionando (HTTP $HTTP_CODE)" >> $LOG_FILE
else
    echo "$(date): ❌ Sitio caído (HTTP $HTTP_CODE)" >> $LOG_FILE
    # Aquí podrías enviar una alerta por email o Slack
fi
