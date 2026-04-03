# 📖 Setup Instructions - Skill Gap Analyzer

## System Requirements

- **Operating System**: Windows, macOS, or Linux
- **Node.js**: Version 14.0 or higher
- **npm**: Version 6.0 or higher
- **Browser**: Modern browser with JavaScript enabled
- **Disk Space**: ~200MB (including node_modules)
- **RAM**: 512MB minimum

## Step-by-Step Installation

### Step 1: Install Node.js and npm

1. Visit https://nodejs.org/
2. Download the LTS (Long Term Support) version
3. Run the installer and follow the prompts
4. Verify installation by opening terminal/command prompt:
   ```bash
   node --version
   npm --version
   ```

### Step 2: Extract Project Files

1. Navigate to the project folder
2. Open terminal/command prompt in the project directory

### Step 3: Install Dependencies

```bash
npm install
```

This will install all required packages listed in `package.json`:
- express (Web server framework)
- cors (Cross-origin support)
- body-parser (Request parsing)
- bcryptjs (Password hashing)
- jsonwebtoken (Authentication)
- dotenv (Environment variables)

### Step 4: Configure Environment

The `.env` file is already configured with defaults:
```
PORT=3000
NODE_ENV=development
JWT_SECRET=your_jwt_secret_key_change_this_in_production
DATABASE_PATH=./backend/data
```

For production, change the JWT_SECRET to a strong random string.

### Step 5: Start the Application

```bash
npm start
```

You should see:
```
✓ Server running on http://localhost:3000
✓ Frontend: http://localhost:3000
✓ API: http://localhost:3000/api
```

### Step 6: Access the Application

Open your browser and navigate to:
```
http://localhost:3000
```

## First Use Walkthrough

### 1. Explore the Home Page
- Read about skill gap analysis
- Understand the features
- Learn how the platform works

### 2. Create an Account
- Click "Login" in the top navigation
- Go to "Sign Up" tab
- Select your user type (Student or Company)
- Fill in your details
- Create a password

### 3. Take a Survey
- After signing up, you'll be redirected to survey
- Or navigate to "Survey" in the menu
- Add your skills with proficiency ratings
- For students: rate your current proficiency
- For companies: rate skill importance
- Submit the survey

### 4. View Analysis
- Go to "Dashboard" to see analysis
- View statistics and charts
- Check personalized recommendations
- See detailed skill comparisons

## Project Structure Details

### Frontend Files
- `index.html` - Home page
- `pages/login.html` - Authentication
- `pages/about.html` - Information about skill gaps
- `pages/survey.html` - Survey form
- `pages/dashboard.html` - Analytics dashboard
- `css/main.css` - Main stylesheet (1000+ lines)
- `css/auth.css` - Authentication page styles
- `js/common.js` - Shared utility functions
- `js/auth.js` - Authentication logic
- `js/survey.js` - Survey form handling
- `js/dashboard.js` - Dashboard functionality with Chart.js

### Backend Files
- `server.js` - Express server setup
- `routes/auth.js` - User authentication endpoints
- `routes/survey.js` - Survey submission endpoints
- `routes/analysis.js` - Data analysis endpoints
- `data/users.json` - User storage (auto-created)
- `data/surveys.json` - Survey responses (auto-created)

## Development Tips

### Using Development Mode (Auto-reload)
```bash
npm run dev
```
This uses nodemon to automatically restart the server when files change.

### Debugging
Open browser Developer Tools (F12) to see:
- Console logs
- Network requests
- JavaScript errors

### Testing the API
You can test API endpoints using curl or Postman:
```bash
# Test signup
curl -X POST http://localhost:3000/api/auth/signup \
  -H "Content-Type: application/json" \
  -d '{
    "email":"test@example.com",
    "password":"password123",
    "fullName":"Test User",
    "userType":"student"
  }'

# Test login
curl -X POST http://localhost:3000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email":"test@example.com",
    "password":"password123"
  }'

# Get analysis
curl http://localhost:3000/api/analysis/gap
```

## Common Issues & Solutions

### Issue: "Cannot find module 'express'"
**Solution**: Run `npm install` again to ensure all packages are installed

### Issue: "Port 3000 already in use"
**Solution**: 
- Change PORT in `.env` file to another port (e.g., 3001)
- Or kill the process using port 3000

### Issue: "CORS error when making requests"
**Solution**: Ensure frontend requests are made to `http://localhost:3000/api`

### Issue: "Data not saving"
**Solution**: 
- Check that `backend/data/` directory exists
- Ensure write permissions in the data folder
- Check `surveys.json` and `users.json` files

### Issue: Charts not displaying on dashboard
**Solution**:
- Clear browser cache (Ctrl+Shift+Delete)
- Check console for JavaScript errors
- Ensure Chart.js library is loaded

### Issue: Can't login after signup
**Solution**:
- Check that password matches exactly (case-sensitive)
- Clear browser cookies and cache
- Try signing up again with a different email

## Performance Optimization

### For Better Performance:
1. Use Chrome or Firefox browsers
2. Keep node_modules optimized: `npm prune`
3. Consider using a production URL with proper CORS setup
4. Enable compression in Express (already configured in CORS)

### Production Deployment:
1. Change `NODE_ENV=production` in `.env`
2. Use a proper database instead of JSON files
3. Set a strong `JWT_SECRET`
4. Use environment variables for sensitive data
5. Enable HTTPS
6. Add rate limiting

## Database Management

### Viewing Stored Data

**Users File** (`backend/data/users.json`):
```json
[
  {
    "id": "1234567890",
    "email": "user@example.com",
    "password": "hashed_password",
    "fullName": "User Name",
    "userType": "student",
    "createdAt": "2024-04-01T10:00:00.000Z"
  }
]
```

**Surveys File** (`backend/data/surveys.json`):
```json
[
  {
    "id": "1234567890",
    "userType": "student",
    "skills": [
      {
        "skillName": "Python",
        "proficiency": 4,
        "importance": 5
      }
    ],
    "experience": 3,
    "expectation": "Want to improve...",
    "submittedAt": "2024-04-01T10:00:00.000Z"
  }
]
```

### Resetting Data
Delete the JSON files in `backend/data/` directory. They will be automatically recreated on next survey submission.

## Customization Guide

### Change Primary Color
Edit `frontend/css/main.css`:
```css
:root {
  --primary-color: #YOUR_COLOR_HERE;
}
```

### Add New Skills to Survey
Edit `frontend/pages/survey.html` and add predefined skill buttons.

### Modify Recommendation Algorithm
Edit `backend/routes/analysis.js` and adjust the priority calculation logic.

### Change Port Number
Edit `.env`:
```
PORT=3001
```

## Stopping the Application

Press `Ctrl+C` in the terminal where npm start is running.

## Getting Help

1. Check console errors (browser F12 or terminal)
2. Review the README.md file
3. Check API response in network tab
4. Verify all dependencies are installed with `npm install`

## Next Steps

After successful installation:
1. ✅ Explore the home page
2. ✅ Read the about page
3. ✅ Create a test account
4. ✅ Submit a survey
5. ✅ View the dashboard
6. ✅ Check recommendations

---

**Enjoy using Skill Gap Analyzer!** 🚀

For questions or issues, please refer to the README.md file or check the browser console for error messages.
