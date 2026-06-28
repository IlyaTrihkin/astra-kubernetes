#!/bin/bash
# ============================================
# Установка K3s на Astra Linux
# ============================================

set -e

echo "=============================="
echo "Установка K3s (легкий Kubernetes)"
echo "=============================="

# 1. Установка K3s
curl -sfL https://get.k3s.io | sh -

# 2. Проверка статуса
sudo systemctl status k3s --no-pager

# 3. Настройка kubectl
mkdir -p ~/.kube
sudo cp /etc/rancher/k3s/k3s.yaml ~/.kube/config
sudo chown $(id -u):$(id -g) ~/.kube/config

# 4. Добавление alias для kubectl
echo "alias kubectl='kubectl'" >> ~/.bashrc
source ~/.bashrc

echo "=============================="
echo "✅ K3s установлен!"
echo "Проверьте: kubectl get nodes"
