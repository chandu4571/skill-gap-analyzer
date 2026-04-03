# 🚀 Quick Start Guide

## Installation (2 minutes)

```bash
# 1. Navigate to project folder
cd abeist

# 2. Install dependencies
npm install

# 3. Start the server
npm start

# 4. Open browser
# http://localhost:3000
```

## File Structure at a Glance

```
abeist/
├── backend/
│   ├── server.js (Main Express server)
│   ├── routes/ (API endpoints)
│   │   ├── auth.js (Login/Signup)
│   │   ├── survey.js (Survey data)
│   │   └── analysis.js (Skill gap analysis)
│   └── data/ (JSON storage)
├── frontend/
│   ├── index.html (Home)
│   ├── css/ (Styling)
│   ├── js/ (Functionality)
│   └── pages/ (Other pages)
├── package.json (Dependencies)
├── .env (Configuration)
└── README.md (Full documentation)
```

## Key Pages

| Page | URL | Purpose |
|------|-----|---------|
| Home | `/` | Welcome & features |
| About | `/about` | Skill gap info |
| Survey | `/survey` | Data collection |
| Dashboard | `/dashboard` | Analysis & charts |
| Login | `/login` | Authentication |

## API Endpoints

```
POST   /api/auth/signup         - Register user
POST   /api/auth/login          - Login user
POST   /api/survey/submit       - Submit survey
GET    /api/analysis/gap        - Get skill gaps
GET    /api/analysis/recommendations - Get recommendations
GET    /api/analysis/statistics - Get stats
```

## Default Credentials

No default credentials (users create their own account)

## Troubleshooting

| Problem | Solution |
|---------|----------|
| Port in use | Change PORT in .env |
| CORS error | Ensure requests use localhost:3000 |
| No data | Run survey first |
| Charts missing | Clear cache, check console |

## Technologies Used

- **Frontend**: HTML5, CSS3, JavaScript (ES6+), Chart.js
- **Backend**: Node.js, Express.js
- **Database**: JSON files
- **Security**: bcryptjs, JWT
- **Styling**: Custom CSS with variables

## Features Implemented ✅

- ✅ Modern responsive UI
- ✅ Home page with features
- ✅ About skill gap page
- ✅ Interactive survey form
- ✅ Dashboard with analytics
- ✅ Chart.js visualizations
- ✅ Login/Signup system
- ✅ AI-based recommendations
- ✅ Skill comparison analysis
- ✅ Clean code with comments
- ✅ Comprehensive documentation

## Next Steps

1. Run `npm install`
2. Run `npm start`
3. Visit `http://localhost:3000`
4. Create an account
5. Take a survey
6. View the dashboard

## For Development

```bash
# Auto-reload on file changes
npm run dev

# Check Node version
node --version

# Check npm version
npm --version
```

## Important Files to Customize

- **Colors**: Edit in `frontend/css/main.css` (`:root` section)
- **Skill Categories**: Edit `frontend/pages/survey.html`
- **Analysis Logic**: Edit `backend/routes/analysis.js`
- **API Config**: Edit `.env` file

## Questions?

1. Read README.md for comprehensive guide
2. Read SETUP.md for detailed setup instructions
3. Check DEVELOPMENT.md for technical details
4. Check browser console for errors (F12)

---

**Happy coding!** 🎉
