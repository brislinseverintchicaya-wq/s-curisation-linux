#!/bin/bash
echo "[$(date '+%F %T')] ALERTE : ban SSH sur $1 (prison $2)" >> /var/log/alertes_secu.log
