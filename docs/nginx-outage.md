# Nginx outage (lab)
**Symptom:** curl could not connect on port 80.
**Cause:** lab.conf in /etc/nginx/conf.d had an unclosed bracket.
**Found with:** nginx -t and journalctl.
**Fix:** Removed lab.conf, tested the settings, restarted Nginx.
**Prevention:** Run nginx -t before every restart.
