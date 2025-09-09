# Trivy Demo：CI/CD 中的 Docker Image 安全掃描

## 專案結構

```
trivy-demo/
├── .github/workflows/ci.yml   # GitHub Actions：Trivy 掃描
├── Dockerfile                 # 建立 Python App 映像檔
├── main.py                    # 簡單的 Flask App
├── requirements.txt           # 相依套件
└── README.md
```

---

## 本機執行

```bash
# 安裝相依
pip install -r requirements.txt

# 啟動應用
python main.py
```

---

## 使用 Docker

```bash
# 建立映像檔
docker build -t my-app:latest .

# 啟動容器
docker run --rm -p 5000:5000 my-app:latest
```

---

## 使用 Trivy 掃描

```bash
# 安裝 Trivy (macOS)
brew install aquasecurity/trivy/trivy

# 掃描映像檔
trivy image my-app:latest
```

---

## GitHub Actions 範例

`.github/workflows/ci.yml`

```yaml
name: CI with Trivy Scan
on: [push, pull_request]

jobs:
  scan:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: docker build -t my-app:latest .
      - uses: aquasecurity/trivy-action@master
        with:
          image-ref: my-app:latest
          format: table
          exit-code: 0
```

---

要不要我再幫你加一個 **`main.py` 的最小 Flask 範例**，讓你只要 clone 下來就能馬上跑起來？
