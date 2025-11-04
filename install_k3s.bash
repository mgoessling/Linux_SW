#!/bin/bash
# Installstion von K3s
curl -sfL https://get.k3s.io | sh -
#Rechte richtig setzem für k3s,yaml, damit kubectl genutzt werden kann
chmod 644 /etc/rancher/k3s/k3s.yaml
# Prüfung, ob K3s läuft
systemctl status k3s
echo "Alle gut?"
read weiter
kubectl get all -n kube-system
echo "------------------- FERTIG ! -------------------"