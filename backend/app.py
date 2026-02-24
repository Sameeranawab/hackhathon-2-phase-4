from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
from typing import Optional, List
import os
from dotenv import load_dotenv
from huggingface_hub import InferenceClient
import re

# Load environment variables
load_dotenv()

app = FastAPI(title="Task Management Chatbot API")

# Initialize Hugging Face client
HF_TOKEN = os.getenv("HF_TOKEN", "")
HF_MODEL = os.getenv("HF_MODEL", "microsoft/Phi-3-mini-4k-instruct")

client = None
if HF_TOKEN:
    client = InferenceClient(token=HF_TOKEN)

# CORS middleware - allow all origins for Hugging Face
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# In-memory storage for to-do items
todos = []

class ChatMessage(BaseModel):
    message: str
    language: Optional[str] = "en"

class TodoItem(BaseModel):
    id: Optional[int] = None
    task: str
    completed: bool = False

class ChatResponse(BaseModel):
    response: str
    action: Optional[str] = None
    data: Optional[List[TodoItem]] = None

# System prompt for the AI chatbot
SYSTEM_PROMPT = """You are a helpful task management chatbot assistant. You help users manage their to-do lists.
You can understand and respond in English, Urdu (اردو), and Hindi (हिंदी).

Available commands users can use:
- "Add task: [task name]" or "Create task: [task name]" - to add a new task
- "List tasks" or "Show tasks" - to view all tasks
- "Complete task [id]" or "Done task [id]" - to mark a task as complete
- "Delete task [id]" or "Remove task [id]" - to delete a task

Keep your responses concise and helpful. If the user wants to perform an action, acknowledge it and tell them what action you're taking."""

def generate_ai_response(message: str, language: str = "en") -> str:
    """Generate AI response using Hugging Face or fallback to rule-based"""
    message_lower = message.lower()

    # Try Hugging Face inference if available
    if client:
        try:
            prompt = f"""<|system|>
{SYSTEM_PROMPT}
<|user|>
{message}
<|assistant|>"""

            response = client.text_generation(
                prompt,
                max_new_tokens=150,
                temperature=0.7,
                top_p=0.95
            )
            return response.strip()
        except Exception as e:
            print(f"Hugging Face inference failed: {e}")
            # Fallback to rule-based responses

    # Fallback rule-based responses
    # Greeting responses
    if any(word in message_lower for word in ["hello", "hi", "hey", "سلام", "السلام"]):
        if language == "ur":
            return "وعلیکم السلام! میں آپ کی کیسے مدد کر سکتا ہوں؟"
        elif language == "hi":
            return "नमस्ते! मैं आपकी कैसे मदद कर सकता हूँ?"
        return "Hello! How can I help you with your tasks today?"

    # To-do related commands
    if "add" in message_lower or "create" in message_lower or "شامل کریں" in message_lower:
        return "I can help you add a task. What would you like to add to your to-do list?"

    if "list" in message_lower or "show" in message_lower or "دکھائیں" in message_lower:
        return "Here are your current tasks. Would you like me to show them?"

    if "complete" in message_lower or "done" in message_lower or "مکمل" in message_lower:
        return "Great! Which task would you like to mark as complete?"

    if "delete" in message_lower or "remove" in message_lower or "حذف" in message_lower:
        return "Which task would you like to remove?"

    # Default response
    if language == "ur":
        return "میں آپ کے ٹاسک مینجمنٹ میں مدد کر سکتا ہوں۔ آپ کیا کرنا چاہتے ہیں؟"
    elif language == "hi":
        return "मैं आपके कार्य प्रबंधन में मदद कर सकता हूँ। आप क्या करना चाहते हैं?"
    return "I can help you manage your to-do list. You can add, list, complete, or delete tasks. What would you like to do?"

@app.get("/")
def read_root():
    return {"message": "Task Chatbot API", "status": "running", "ai": "hugging_face" if client else "rule_based"}

@app.get("/health")
def health_check():
    return {"status": "healthy", "ai_enabled": client is not None}

@app.post("/chat", response_model=ChatResponse)
def chat(chat_message: ChatMessage):
    """Chat endpoint that processes user messages and manages to-do items"""
    message = chat_message.message
    language = chat_message.language

    # Generate AI response
    ai_response = generate_ai_response(message, language)

    # Parse actions from message
    action = None
    if "add" in message.lower() or "شامل کریں" in message.lower():
        action = "add_todo"
    elif "list" in message_lower or "دکھائیں" in message_lower:
        action = "list_todos"
    elif "complete" in message.lower() or "done" in message_lower:
        action = "complete_todo"
    elif "delete" in message.lower() or "حذف" in message_lower:
        action = "delete_todo"

    return ChatResponse(
        response=ai_response,
        action=action,
        data=todos if action == "list_todos" else None
    )

@app.get("/todos", response_model=List[TodoItem])
def get_todos():
    """Get all to-do items"""
    return todos

@app.post("/todos", response_model=TodoItem)
def create_todo(todo: TodoItem):
    """Create a new to-do item"""
    todo.id = len(todos) + 1
    todos.append(todo)
    return todo

@app.put("/todos/{todo_id}", response_model=TodoItem)
def update_todo(todo_id: int, todo_update: TodoItem):
    """Update a to-do item"""
    for todo in todos:
        if todo.id == todo_id:
            todo.task = todo_update.task
            todo.completed = todo_update.completed
            return todo
    raise HTTPException(status_code=404, detail="Todo not found")

@app.delete("/todos/{todo_id}")
def delete_todo(todo_id: int):
    """Delete a to-do item"""
    global todos
    for i, todo in enumerate(todos):
        if todo.id == todo_id:
            todos.pop(i)
            return {"message": "Todo deleted successfully"}
    raise HTTPException(status_code=404, detail="Todo not found")

@app.post("/todos/{todo_id}/complete", response_model=TodoItem)
def complete_todo(todo_id: int):
    """Mark a to-do item as complete"""
    for todo in todos:
        if todo.id == todo_id:
            todo.completed = True
            return todo
    raise HTTPException(status_code=404, detail="Todo not found")

if __name__ == "__main__":
    import uvicorn
    port = int(os.getenv("PORT", 8000))
    uvicorn.run(app, host="0.0.0.0", port=port)
