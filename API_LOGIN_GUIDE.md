# API Login Integration Guide

## 📋 Overview
Your app now has a complete API login system integrated with:
- ✅ API model classes (ApiModel, User)
- ✅ Authentication service with proper error handling
- ✅ Debug logging utility
- ✅ Login screen with API login button
- ✅ Proper JSON encoding/decoding

---

## 🔧 API Details

### Endpoint
```
POST https://fake.jsonmockapi.com/auth/login
```

### Request Headers
```
Content-Type: application/json
Accept: application/json
```

### Request Body
```json
{
  "email": "user@example.com",
  "password": "password123"
}
```

### Expected Response (Success - 200)
```json
{
  "status": "success",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "expires_in": 3600,
  "user": {
    "id": 1,
    "name": "John Doe",
    "email": "user@example.com"
  }
}
```

---

## 🧪 Testing the API

### Test Credentials
You can use these sample credentials to test:
```
Email: test@example.com
Password: password123

OR

Email: demo@test.com
Password: demo123
```

### How to Test
1. **Start your Flutter app** (Windows, Chrome, or Android)
2. **Click "API Login"** button on the login screen (only visible in login mode, not sign-up)
3. **Enter test credentials**
4. **Click the blue "API Login" button**
5. **Check the console output** for debug logs

---

## 📊 Console Output Examples

### ✅ Successful Login
```
🚀 TechInfo API | 📤 REQUEST
  Endpoint: https://fake.jsonmockapi.com/auth/login
  Data: {email: test@example.com, password: password123}

🚀 TechInfo API | ✅ SUCCESS (POST /auth/login)
  Response: {"status":"success","token":"...","expires_in":3600,...}

📡 Calling API with email: test@example.com
✅ API Success!
📊 Response Status: success
🔐 Token: eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
⏱️ Expires In: 3600 seconds
👤 User: John Doe (test@example.com)
```

### ❌ Failed Login
```
🚀 TechInfo API | 📤 REQUEST
  Endpoint: https://fake.jsonmockapi.com/auth/login
  Data: {email: wrong@example.com, password: wrong}

🚀 TechInfo API | ❌ ERROR (POST /auth/login)
  Error: Invalid credentials

❌ API Error: Exception: ❌ Invalid email or password
```

---

## 📁 File Structure

```
lib/
├── models/
│   ├── api_models.dart          # API response models
│   ├── tech_model.dart
│   └── video_tutorial_model.dart
├── services/
│   ├── auth_api_service.dart    # API client
│   └── api_logger.dart          # Debug logger
└── screens/
    └── login_screen.dart        # UI with API login button
```

---

## 🐛 Debugging Checklist

- [ ] Check console for API request logs (📤 REQUEST)
- [ ] Verify response status in console (✅ SUCCESS or ❌ ERROR)
- [ ] Ensure email format is valid (contains @)
- [ ] Check internet connection
- [ ] Verify token is not empty in response
- [ ] Check user object has id, name, and email

---

## 🔐 API Error Codes

| Status Code | Meaning | Solution |
|------------|---------|----------|
| 200 | Success | Login works ✓ |
| 401 | Unauthorized | Wrong email/password |
| 404 | Not Found | User doesn't exist |
| 500 | Server Error | API server issue |
| Timeout | Network Issue | Check internet connection |

---

## 💾 Data Persistence

After successful login, you can:
1. Store the token in secure storage (using secure_storage package)
2. Use the token for future API calls in headers:
   ```
   Authorization: Bearer {token}
   ```
3. Save user data in local database

---

## 🚀 Next Steps

1. ✅ Test API login with test credentials
2. Add token storage (recommended: `flutter_secure_storage`)
3. Add token refresh mechanism
4. Use token for authenticated API calls
5. Add logout functionality

---

## 📞 Quick Reference

**API Service Class**: [lib/services/auth_api_service.dart](../services/auth_api_service.dart)
**Login Screen**: [lib/screens/login_screen.dart](../screens/login_screen.dart)
**API Models**: [lib/models/api_models.dart](../models/api_models.dart)
**Debug Logger**: [lib/services/api_logger.dart](../services/api_logger.dart)

