# ☸️ Astra Kubernetes

Установка Kubernetes (MicroK8s) на Astra Linux и развёртывание тестового приложения `astra-logger`.

---

## 📦 Что входит

- `install-microk8s.sh` — установка MicroK8s
- Манифесты: Deployment, Service, Ingress
- Инструкция по загрузке образа и развёртыванию

---

## 🚀 Установка MicroK8s

```bash
git clone https://github.com/IlyaTrihkin/astra-kubernetes.git
cd astra-kubernetes
chmod +x install-microk8s.sh
./install-microk8s.sh
