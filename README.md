# workspace-portal-deploy

Deploy for the staff workspace portal (branch offices). Liferay 7.2 behind nginx.
Live at https://admin.workspace.falconlinknetworks.ae

## What's here
- `docker-compose.yml` — the Liferay container
- `portal-ext.properties` — portal config, mounted into the container
- `nginx/workspace.conf` — TLS vhost / reverse proxy
- `deploy.sh` — pull + restart

## Deploy
```bash
./deploy.sh
```
or by hand:
```bash
docker compose pull
docker compose up -d
docker compose logs -f portal
```
nginx vhost goes in `/etc/nginx/sites-available/`, symlink it into `sites-enabled/`, then `nginx -t && systemctl reload nginx`.

## Notes
- Still on 7.2.0 GA1 — TODO: upgrade after the branch rollout settles.
- If the portal keeps redirecting to `localhost`, the request Host isn't in
  `virtual.hosts.valid.hosts` — add it and restart the container.
