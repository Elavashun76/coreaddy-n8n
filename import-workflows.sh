#!/bin/sh
echo "Importing Coreaddy agent workflows..."
for f in /home/node/.n8n/workflows/*.json; do
  n8n import:workflow --input="$f" 2>&1
done
echo "All workflows imported. Starting n8n..."
