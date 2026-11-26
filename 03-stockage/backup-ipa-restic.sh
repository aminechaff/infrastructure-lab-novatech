#!/usr/bin/env bash
set -euo pipefail

if [ -z "${RESTIC_PASSWORD:-}" ]; then
  echo "Définissez RESTIC_PASSWORD dans l'environnement" >&2
  exit 1
fi
REPO="${RESTIC_REPOSITORY:-sftp:root@10.0.40.20:/srv/restic-repo}"

# Lancer la sauvegarde
ipa-backup

LATEST_BACKUP=$(ls -dt /var/lib/ipa/backup/ipa-full-* | head -n 1)
if [ -d "$LATEST_BACKUP" ]; then
  restic -r "$REPO" backup "$LATEST_BACKUP"
else
  echo "Aucune sauvegarde FreeIPA trouvée" >&2
  exit 1
fi

# Application de la rétention
restic -r "$REPO" forget --keep-daily 7 --keep-weekly 4 --prune
