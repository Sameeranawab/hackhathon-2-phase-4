# 🚀 Complete Deployment Guide - Task Chatbot

## ❌ ERR_CONNECTION_REFUSED کا حل

یہ error اس لیے آ رہا ہے کیونکہ:
1. Docker Desktop run نہیں ہے
2. یا Python install نہیں ہے
3. یا backend service start نہیں ہوئی

---

## ✅ طریقہ 1: Hugging Face Spaces پر Deploy کریں (Recommended)

یہ سب سے آسان طریقہ ہے۔ آپ کو Docker یا Python install کرنے کی ضرورت نہیں۔

### Step 1: Python Install کریں (صرف ایک بار)

1. Microsoft Store کھولیں
2. Search کریں: "Python 3.11"
3. Install کریں
4. Restart کریں

### Step 2: Hugging Face Token حاصل کریں

1. [Hugging Face](https://huggingface.co/) پر جائیں
2. Login/Signup کریں
3. Profile Picture > Settings > Access Tokens
4. "New Token" پر کلک کریں
5. Name دیں: `task-chatbot`
6. Role: **Write** منتخب کریں
7. Token کو **copy** کریں (یہ صرف ایک بار دکھایا جائے گا)

### Step 3: Hugging Face Space بنائیں

1. [Hugging Face Spaces](https://huggingface.co/spaces) پر جائیں
2. **"Create new Space"** پر کلک کریں
3. یہ معلومات بھریں:
   - **Space name**: `task-chatbot-backend`
   - **License**: MIT
   - **Space SDK**: **Docker** منتخب کریں ⚠️
   - **Visibility**: Public
4. **"Create Space"** پر کلک کریں

### Step 4: Files Upload کریں

اپنے `backend` فولڈر سے یہ 3 فائلز upload کریں:

1. **app.py** - Main application code
2. **requirements.txt** - Python dependencies
3. **Dockerfile** - Docker configuration

**Upload کرنے کا طریقہ:**
- Space کے page پر "Files" > "Add file" > "Upload files"
- تینوں فائلز select کریں
- "Commit changes to main" پر کلک کریں

### Step 5: Environment Variables Set کریں

1. Space کے page پر **"Settings"** ٹیب پر کلک کریں
2. نیچے scroll کریں **"Repository secrets"** تک
3. یہ variables add کریں:

| Variable Name | Value |
|--------------|-------|
| `HF_TOKEN` | اپنا Hugging Face token (Step 2 والا) |
| `HF_MODEL` | `microsoft/Phi-3-mini-4k-instruct` |
| `PORT` | `8000` |

4. ہر variable کے بعد "Save" کریں

### Step 6: Deploy کا انتظار کریں

- Space خودکار deploy ہو جائے گا
- "Building" سے "Running" ہو جائے گا
- یہ 2-5 منٹ لگ سکتا ہے

### Step 7: API Test کریں

آپ کی API URL:
```
https://[your-username]-task-chatbot-backend.hf.space
```

Browser میں کھولیں:
- `https://[your-username]-task-chatbot-backend.hf.space/` - API status
- `https://[your-username]-task-chatbot-backend.hf.space/health` - Health check
- `https://[your-username]-task-chatbot-backend.hf.space/docs` - API docs

---

## ✅ طریقہ 2: Local Run کریں (بغیر Docker کے)

### Step 1: Python Install کریں

1. [Python.org](https://www.python.org/downloads/) سے Python 3.11 download کریں
2. Install کریں (✓ Add Python to PATH منتخب کریں)
3. Restart کریں

### Step 2: Dependencies Install کریں

```bash
cd "C:\Users\Sameera Nawab\Desktop\phase 4\backend"
pip install -r requirements.txt
```

### Step 3: Backend Run کریں

```bash
python app.py
```

### Step 4: Test کریں

Browser میں کھولیں: `http://localhost:8000`

---

## ✅ طریقہ 3: Docker Desktop کے ساتھ

### Step 1: Docker Desktop Install کریں

1. [Docker Desktop](https://www.docker.com/products/docker-desktop/) download کریں
2. Install کریں
3. Restart کریں
4. Docker Desktop start کریں

### Step 2: Docker Compose Run کریں

```bash
cd "C:\Users\Sameera Nawab\Desktop\phase 4"
docker-compose up --build
```

### Step 3: Access کریں

- Frontend: `http://localhost:3000`
- Backend: `http://localhost:8000`

---

## 🔧 Troubleshooting

### ERR_CONNECTION_REFUSED

```bash
# Check if port 8000 is in use
netstat -ano | findstr :8000

# Kill the process
taskkill /F /PID <process_id>

# Restart
python app.py
```

### Python Not Found

1. Microsoft Store سے Python install کریں
2. یا [Python.org](https://www.python.org/downloads/) سے download کریں

### Docker Not Running

1. Docker Desktop start کریں
2. System tray میں Docker icon دیکھیں
3. Green ہونے کا انتظار کریں

---

## 📱 Frontend کو Backend سے Connect کریں

Hugging Face deploy کرنے کے بعد:

`frontend/index.html` میں یہ line update کریں:

```javascript
const API_URL = 'https://[your-username]-task-chatbot-backend.hf.space';
```

---

## 📞 Next Steps

1. ✅ Hugging Face Space بنائیں
2. ✅ Backend upload کریں
3. ✅ Environment variables set کریں
4. ✅ Deploy کا انتظار کریں
5. ✅ API test کریں
6. ✅ Frontend کو connect کریں

کوئی مسئلہ ہو تو WhatsApp پر screenshot بھیجیں!
