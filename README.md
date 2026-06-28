# ☸️ Astra Kubernetes (kind)

Установка Kubernetes на Astra Linux с помощью **kind** (Kubernetes in Docker).  
Развёртывание тестового приложения `astra-logger` в кластере.

---

## 📦 Что входит

- `install-kind.sh` — установка kind и kubectl
- `deployment.yaml` — Deployment для `astra-logger`
- `service.yaml` — Service для доступа к подам
- `README.md` — инструкция

---

## 🚀 Установка Docker

> Для Astra Linux на базе Debian Buster

```bash
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh
sudo usermod -aG docker $USER
# выйди и зайди заново
docker --version   # должно быть >= 20.10
```

---

## 🛠️ Установка kind и kubectl

```bash
# kind
curl -Lo ./kind https://kind.sigs.k8s.io/dl/v0.26.0/kind-linux-amd64
chmod +x ./kind
sudo mv ./kind /usr/local/bin/kind

# kubectl
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
chmod +x kubectl
sudo mv kubectl /usr/local/bin/
```

---

## 🧪 Создание кластера

```bash
kind create cluster --name astra-cluster
kubectl cluster-info --context kind-astra-cluster
```

---

## 📦 Загрузка образа и развёртывание

```bash
# сохранить образ astra-logger (из предыдущего проекта)
docker save astra-logger:latest -o astra-logger.tar
kind load image-archive astra-logger.tar --name astra-cluster

# применить манифесты
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml
```

---

## 🧪 Проверка

```bash
kubectl get pods
kubectl get services
kubectl logs deployment/astra-logger-deployment
```

---

## 👤 Автор

Илья Тришкин — специалист по информационной безопасности.

#### GitHub: 
https://github.com/IlyaTrihkin

#### TenChat: 
https://tenchat.ru/ilya_trishkin

#### Habr: 
https://habr.com/ru/users/ilya_trishkin

---

## 📄 Лицензия

Этот проект распространяется под лицензией MIT. Подробнее см. [LICENSE](LICENSE).
