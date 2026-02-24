# Task Management Chatbot - Hugging Face Spaces Deployment

## 🚀 Hugging Face Spaces پر Deploy کرنے کا طریقہ

### Step 1: Hugging Face Token حاصل کریں

1. [Hugging Face](https://huggingface.co/) پر جائیں
2. Login کریں یا اکاؤنٹ بنائیں
3. Settings > Access Tokens پر جائیں
4. "New Token" پر کلک کریں
5. Token کو copy کریں

### Step 2: Backend کو Local Test کریں

```bash
cd backend
pip install -r requirements.txt
python app.py
```

Browser میں کھولیں: `http://localhost:8000`

### Step 3: Hugging Face Space بنائیں

1. [Hugging Face Spaces](https://huggingface.co/spaces) پر جائیں
2. "Create new Space" پر کلک کریں
3. Space کا نام دیں (مثال: `task-chatbot-backend`)
4. **Space SDK: Docker** منتخب کریں
5. Visibility: **Public** رکھیں
6. "Create Space" پر کلک کریں

### Step 4: Files Upload کریں

اپنے `backend` فولڈر کی یہ فائلز upload کریں:
- `app.py`
- `requirements.txt`
- `Dockerfile`

### Step 5: Dockerfile (Hugging Face کے لیے)

```dockerfile
FROM python:3.11-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 8000

CMD ["python", "app.py"]
```

### Step 6: Environment Variables Set کریں

1. Space کی Settings میں جائیں
2. "Repository secrets" میں:
   - `HF_TOKEN` = اپنا Hugging Face token
   - `HF_MODEL` = `microsoft/Phi-3-mini-4k-instruct`
   - `PORT` = `8000`

### Step 7: Deploy

Files upload کرنے کے بعد، Hugging Face خودکار deploy کرے گا۔
Status "Running" ہو جائے گا۔

### Step 8: API URL

آپ کی API URL ہو گی:
```
https://[your-username]-task-chatbot-backend.hf.space
```

## 🔧 Local Testing

### Backend کو چلائیں:
```bash
cd backend
python app.py
```

### Test کریں:
- `http://localhost:8000` - API status
- `http://localhost:8000/health` - Health check
- `http://localhost:8000/todos` - Get all tasks
- `http://localhost:8000/docs` - API documentation

## 📱 Frontend کو Backend سے Connect کریں

Frontend میں API URL اپڈیٹ کریں:
```javascript
const API_URL = 'https://[your-username]-task-chatbot-backend.hf.space';
```

## ❌ ERR_CONNECTION_REFUSED کا حل

یہ error تب آتا ہے جب:
1. Backend run نہیں ہو رہا
2. Port 8000 already use ہو رہا ہے
3. Firewall block کر رہا ہے

### Solution:
```bash
# Check if port is in use
netstat -ano | findstr :8000

# Kill the process
taskkill /F /PID <process_id>

# Restart backend
cd backend
python app.py
```

## 📞 Support

کوئی مسئلہ ہو تو WhatsApp پر رابطہ کریں۔
