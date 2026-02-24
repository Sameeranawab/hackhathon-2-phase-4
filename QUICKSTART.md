# 🚀 Quick Start Guide

## ✅ سب کچھ تیار ہے!

### طریقہ کار:

### 1️⃣ Python Install کریں (اگر نہیں ہے)

**Microsoft Store** سے Python 3.11 install کریں:
1. Microsoft Store کھولیں
2. Search کریں: `Python 3.11`
3. Install کریں

یا [Python.org](https://www.python.org/downloads/) سے download کریں

---

### 2️⃣ Backend Run کریں

**PowerShell** میں یہ command چلائیں:
```powershell
.\run.ps1
```

یا **Command Prompt** میں:
```cmd
run.bat
```

---

### 3️⃣ Browser میں کھولیں

Backend run ہونے کے بعد:

| Service | URL |
|---------|-----|
| 🌐 **Backend API** | http://localhost:8000 |
| 📖 **API Docs** | http://localhost:8000/docs |
| ❤️ **Health Check** | http://localhost:8000/health |

---

### 4️⃣ Frontend چلائیں (Optional)

`frontend/index.html` کو browser میں کھولیں:
```
file:///C:/Users/Sameera Nawab/Desktop/phase 4/frontend/index.html
```

یا Live Server extension استعمال کریں (VS Code)

---

## 🔧 Localhost Links

### Backend:
- **Main API:** http://localhost:8000
- **API Documentation:** http://localhost:8000/docs
- **Health Check:** http://localhost:8000/health
- **Chat Endpoint:** http://localhost:8000/chat
- **Todos:** http://localhost:8000/todos

### Frontend:
- **UI:** `frontend/index.html` کو browser میں کھولیں

---

## ❌ ERR_CONNECTION_REFUSED کا حل

اگر یہ error آئے تو:

1. **Check if backend is running:**
   ```cmd
   netstat -ano | findstr :8000
   ```

2. **Kill existing process:**
   ```cmd
   taskkill /F /PID <process_id>
   ```

3. **Restart backend:**
   ```powershell
   .\run.ps1
   ```

---

## 📞 Test کریں

1. Backend run کریں (`.\run.ps1`)
2. Browser میں کھولیں: http://localhost:8000
3. API docs دیکھیں: http://localhost:8000/docs
4. Frontend کھولیں اور chat کریں

---

## 🎉 مکمل ہو گیا!

کوئی مسئلہ ہو تو screenshot لے کر WhatsApp پر بھیجیں!
