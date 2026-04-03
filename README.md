# 🎯 Skill Gap Analyzer

A modern, full-stack web application for identifying and analyzing skill gaps between what students know and what the industry requires.

## ✨ Features

### Core Features
- **Interactive Survey System**: Comprehensive surveys for both students and companies
- **Resume Upload & Skill Extraction**: Upload resume (PDF/TXT) to automatically extract skills
- **Data Analytics Dashboard**: Real-time visualization of skill gaps and trends
- **AI-Based Recommendations**: Personalized skill improvement suggestions
- **Intelligent Chatbot Assistant**: Smart FAQ matching with contextual responses
- **User Authentication**: Secure login/signup system with JWT tokens
- **Skill Comparison**: Visual comparison between student proficiency and industry requirements
- **Priority-Based Analysis**: Skills ranked by importance and gap size
- **Kaggle Benchmark Integration**: Compare skills against real industry standards from Kaggle data
- **📹 YouTube Video Tracking**: Automatically track and mark sessions as completed when users watch recommended YouTube videos
- **Learning Progress Dashboard**: Visual display of completed learning sessions and skills mastered

### Technical Highlights
- **Modern UI**: Responsive design with clean, professional interface
- **Chart.js Integration**: Beautiful data visualizations and analytics
- **RESTful API**: Well-structured backend APIs
- **Local Data Storage**: JSON-based data persistence
- **Security**: Password hashing with bcryptjs and JWT authentication

## 📋 Project Structure

```
abeist/
├── frontend/                    # Frontend application
│   ├── index.html              # Home page
│   ├── css/
│   │   ├── main.css            # Main stylesheet
│   │   └── auth.css            # Authentication styles
│   ├── js/
│   │   ├── common.js           # Utility functions
│   │   ├── auth.js             # Authentication logic
│   │   ├── survey.js           # Survey form handling
│   │   └── dashboard.js        # Dashboard functionality
│   └── pages/
│       ├── login.html          # Login/Signup page
│       ├── about.html          # About skill gap page
│       ├── survey.html         # Survey form page
│       └── dashboard.html      # Analytics dashboard
├── backend/                     # Node.js/Express backend
│   ├── server.js               # Main server file
│   ├── data/                   # Data storage
│   │   ├── users.json          # User data
│   │   └── surveys.json        # Survey responses
│   └── routes/
│       ├── auth.js             # Authentication routes
│       ├── survey.js           # Survey routes
│       └── analysis.js         # Analysis & recommendations
├── package.json                # Node.js dependencies
├── .env                        # Environment variables
├── .gitignore                  # Git ignore file
└── README.md                   # This file
```

## 🚀 Quick Start

### Prerequisites
- Node.js (v14 or higher)
- npm (v6 or higher)
- A web browser (Chrome, Firefox, Safari, or Edge)

### Installation

1. **Clone/Extract the project**
   ```bash
   cd abeist
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Start the server**
   ```bash
   npm start
   ```

   The application will run on `http://localhost:3000`

### First Time Setup

1. Open your browser and go to `http://localhost:3000`
2. Click "Get Started" or navigate to `/login`
3. Sign up as a Student or Company representative
4. Fill out the survey with your skills
5. View the dashboard to see skill gap analysis

## 📱 Pages & Functionality

### Home Page (`/`)
- Welcome introduction
- Feature highlights
- Call-to-action buttons
- "How it works" section

### About Page (`/about`)
- Comprehensive explanation of skill gaps
- Why skill gap analysis matters
- Types of skills analyzed
- Platform methodology

### Survey Page (`/survey`)
- Dynamic skill input form
- Support for both students and companies
- Proficiency and importance rating
- Comments and experience section
- Real-time form validation

### Dashboard Page (`/dashboard`)
- Statistics cards showing survey data
- Top 10 skill gaps (bar chart)
- Student proficiency vs industry requirements (radar chart)
- AI-based recommendations
- Detailed skill comparison table
- Priority-based insights

### Login/Signup Page (`/login`)
- Tabbed interface for login and signup
- Email validation
- Password confirmation
- User type selection
- JWT token generation

## 🔌 API Endpoints

### Authentication (`/api/auth`)
- `POST /signup` - Register new user
- `POST /login` - User login
- `POST /verify` - Verify JWT token

### Survey (`/api/survey`)
- `POST /submit` - Submit survey response (with optional resume skills)
- `POST /upload-resume` - Upload resume and extract skills
- `GET /all` - Get all surveys
- `GET /:id` - Get specific survey

### Analysis (`/api/analysis`)
- `GET /gap` - Get skill gap analysis
- `GET /recommendations` - Get AI recommendations
- `GET /statistics` - Get overall statistics
- `GET /kaggle-gap` - Get Kaggle benchmark comparison

## 💻 Development

### Running in Development Mode (with auto-reload)
```bash
npm run dev
```

### Code Structure

**Backend:**
- Express.js server with CORS support
- RESTful API architecture
- JSON file-based data storage
- JWT authentication middleware
- Error handling and validation

**Frontend:**
- Vanilla JavaScript (No frameworks required)
- Chart.js for visualizations
- Responsive CSS Grid layout
- ES6+ features
- Local storage for authentication tokens

## 🎨 Customization

### Adding More Skills
Edit the survey form in `frontend/pages/survey.html` to include additional skill categories.

### Modifying Analysis
Update the analysis algorithm in `backend/routes/analysis.js` to include custom metrics.

### Styling
All CSS is in `frontend/css/main.css` and `frontend/css/auth.css`. Variables are at the top for easy customization:

```css
:root {
  --primary-color: #4f46e5;
  --secondary-color: #06b6d4;
  /* ... more variables ... */
}
```

## 🔒 Security Features

- **Password Hashing**: bcryptjs for secure password storage
- **JWT Tokens**: Secure authentication tokens with expiration
- **CORS**: Cross-origin resource sharing configured
- **Input Validation**: Server-side validation of all inputs
- **XSS Protection**: No inline scripts, proper escaping

## 📊 Data Format

### Survey Response
```json
{
  "userType": "student",
  "skills": [
    {
      "skillName": "Python",
      "proficiency": 4,
      "importance": 5,
      "source": "resume"
    }
  ],
  "experience": 3,
  "expectation": "Additional comments",
  "hasResume": true
}
```

### Resume Processing
The application supports resume upload with automatic skill extraction:
- **Supported Formats**: PDF, TXT (DOC/DOCX parsing available in production)
- **Skill Detection**: Identifies 50+ technical and soft skills
- **Integration**: Extracted skills are merged with manual survey responses
- **API Endpoint**: `POST /api/survey/upload-resume`

### Skill Data
Proficiency/Importance scale: 1-5
- 1: Beginner/Low
- 2: Intermediate/Medium
- 3: Advanced/High
- 4: Expert/Very High
- 5: Master/Critical

### Kaggle Benchmark Data
The application includes Kaggle-sourced industry benchmark data for skill requirements. This data is stored in `backend/data/kaggle_skill_benchmarks.json` and provides real-world proficiency levels for various skills across industries.

**Data Structure:**
```json
[
  {
    "skillName": "Python",
    "industry": "Data Science",
    "requiredLevel": 4.5,
    "source": "Kaggle"
  }
]
```

**Usage:**
- Automatically compared in `/api/analysis/gap` endpoint
- Dedicated endpoint: `/api/analysis/kaggle-gap` for benchmark-focused analysis
- Dashboard displays Kaggle benchmarks alongside student and company data
- Update the JSON file to add new skills or modify existing benchmarks

**Updating Benchmarks:**
1. Download latest data from Kaggle datasets
2. Transform to the required JSON format
3. Replace `backend/data/kaggle_skill_benchmarks.json`
4. Restart the server

## 🐛 Troubleshooting

### Port Already in Use
```bash
# Change port in .env file
PORT=3001
npm start
```

### CORS Errors
Ensure the frontend makes requests to `http://localhost:3000/api`

### Data Not Persisting
Check that `/backend/data/` directory exists and has write permissions

### Charts Not Displaying
- Clear browser cache
- Check browser console for errors
- Ensure Chart.js is properly loaded

## 📈 Future Enhancements

- Database integration (MongoDB/PostgreSQL)
- Advanced AI recommendations with ML
- User profiles and skill history
- Export reports (PDF/Excel)
- Skill recommendations marketplace
- Multi-language support
- Mobile app version
- Real-time analytics
- API rate limiting

## 📝 License

MIT License - Feel free to use and modify this project

## 👥 Contributing

1. Fork the repository
2. Create your feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## 📞 Support

For issues or feature requests, please create an issue in the repository.

## 🙏 Acknowledgments

- Chart.js for beautiful data visualization
- Express.js for robust backend framework
- bcryptjs for secure password handling
- Font Awesome for icons

---

**Created**: 2024
**Last Updated**: April 2026
**Version**: 1.0.0

Enjoy analyzing skill gaps! 🚀
