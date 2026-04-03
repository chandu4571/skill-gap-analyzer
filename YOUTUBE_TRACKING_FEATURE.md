# 🎥 YouTube Video Tracking & Session Completion Feature

## Overview
This feature automatically tracks when users watch YouTube videos in their skill gap learning resources and marks those sessions as completed in the system.

## How It Works

### 1. **User Watches a YouTube Video**
   - User clicks on a YouTube link in the Learning Resources section on the dashboard
   - The frontend automatically captures this event

### 2. **Session Gets Tracked**
   - A session log is created with the following data:
     - User ID and email
     - Resource name and skill name
     - YouTube video URL
     - Timestamp when watching started
     - Watch duration (if applicable)

### 3. **Completion Status is Marked**
   - The session is marked as "completed" in the system
   - A visual badge appears showing "✅ Session Completed" for that skill
   - User receives a success notification

### 4. **Progress is Displayed**
   - A new "📊 Your Learning Progress" section shows:
     - Total sessions started
     - Complete sessions count
     - List of completed skills with badges

## API Endpoints

### Track YouTube Video View
```
POST /api/sessions/track-video
Authorization: Bearer {token}

Body:
{
  "resourceName": "Code with Harry",
  "skillName": "Python",
  "videoUrl": "https://www.youtube.com/@CodeWithHarry",
  "watchDuration": 0  // in seconds (optional)
}

Response:
{
  "success": true,
  "message": "Video session tracked",
  "sessionId": "session_1712667234567",
  "data": {
    "id": "session_1712667234567",
    "userId": "user_123",
    "userEmail": "user@example.com",
    "resourceName": "Code with Harry",
    "skillName": "Python",
    "videoUrl": "https://www.youtube.com/@CodeWithHarry",
    "resourceType": "youtube",
    "completed": true,
    "startedAt": "2026-04-03T14:00:34.567Z",
    "status": "in-progress"
  }
}
```

### Mark Session as Completed
```
PUT /api/sessions/{sessionId}/complete
Authorization: Bearer {token}

Body:
{
  "watchDuration": 3600,      // Total watch time in seconds
  "percentageWatched": 100    // % of video watched
}

Response:
{
  "success": true,
  "message": "Session marked as completed",
  "data": {
    "id": "session_1712667234567",
    "status": "completed",
    "watchDuration": 3600,
    "completedAt": "2026-04-03T15:00:34.567Z"
  }
}
```

### Get User's Session Logs
```
GET /api/sessions/user
Authorization: Bearer {token}

Response:
{
  "totalSessions": 5,
  "completedSessions": 3,
  "inProgressSessions": 2,
  "totalWatchTime": 7200,  // in seconds
  "skillsCovered": ["Python", "JavaScript", "React"],
  "logs": [
    {
      "id": "session_1712667234567",
      "userId": "user_123",
      "resourceName": "Code with Harry",
      "skillName": "Python",
      "videoUrl": "https://www.youtube.com/@CodeWithHarry",
      "watchDuration": 3600,
      "status": "completed",
      "startedAt": "2026-04-03T14:00:34.567Z",
      "completedAt": "2026-04-03T15:00:34.567Z"
    }
    // ... more sessions
  ]
}
```

### Check Completion Status for a Skill
```
GET /api/sessions/check-completion/{skillName}
Authorization: Bearer {token}

Response:
{
  "skillName": "Python",
  "isCompleted": true,
  "viewCount": 3,
  "completedCount": 2,
  "lastViewedAt": "2026-04-03T15:00:34.567Z",
  "logs": [...]
}
```

### Get Overall Learning Progress Summary
```
GET /api/sessions/summary
Authorization: Bearer {token}

Response:
{
  "totalSessions": 5,
  "completedSessions": 3,
  "skillCompletion": [
    {
      "skill": "Python",
      "sessionsStarted": 2,
      "sessionsCompleted": 2,
      "totalWatchTime": 5400,
      "resources": ["Code with Harry", "Tech with Tim"]
    },
    {
      "skill": "JavaScript",
      "sessionsStarted": 2,
      "sessionsCompleted": 1,
      "totalWatchTime": 3600,
      "resources": ["Traversy Media", "The Net Ninja"]
    }
  ],
  "recentActivity": [...]
}
```

## Frontend Implementation

### 1. YouTube Tracking Setup
Located in: `frontend/js/dashboard.js`

The `setupYouTubeTracking()` function:
- Listens for clicks on all YouTube links in resources
- Extracts skill name and resource information
- Calls the `track-video` API
- Shows a success notification
- Updates the progress display

### 2. Session Summary Display
Located in: `frontend/js/dashboard.js`

The `displaySessionSummary()` function:
- Creates a progress card showing:
  - Total sessions started
  - Sessions completed with green checkmark
  - List of completed skills with badges

### 3. Resource Rendering
Located in: `frontend/js/dashboard.js`

The `renderLearningResources()` function now:
- Fetches completion status for each skill
- Displays "✅ Session Completed" badge for completed skills
- Updates dynamically when new sessions are tracked

## Backend Implementation

### Session Routes File
Location: `backend/routes/sessions.js`

**Features:**
- Track YouTube video views with user context
- Mark sessions as completed
- Retrieve user's session history
- Check completion status per skill
- Generate learning progress summary

### Data Storage
Location: `backend/data/session-logs.json`

**Format:**
```json
[
  {
    "id": "session_1712667234567",
    "userId": "user_123",
    "userEmail": "user@example.com",
    "resourceName": "Code with Harry",
    "skillName": "Python",
    "videoUrl": "https://www.youtube.com/@CodeWithHarry",
    "resourceType": "youtube",
    "watchDuration": 3600,
    "completed": true,
    "startedAt": "2026-04-03T14:00:34.567Z",
    "completedAt": "2026-04-03T15:00:34.567Z",
    "status": "completed"
  }
]
```

## Server Integration

### Main Server File
Location: `backend/server.js`

**Changes Made:**
- Imported sessions routes: `const sessionsRoutes = require('./routes/sessions');`
- Registered route: `app.use('/api/sessions', sessionsRoutes);`

## User Flow Example

1. **User completes survey** → Dashboard loads with recommended resources
2. **User sees learning resources** → Each resource has "Open Resource" button
3. **User clicks YouTube link** → 
   - Browser opens YouTube
   - Frontend captures the click
   - Session is logged to backend
   - "✅ Session Completed" badge appears
   - Success notification shows: "📹 Watching 'Code with Harry' for Python!"
4. **Progress updates** → 
   - "📊 Your Learning Progress" card updates
   - Shows "✅ Python (1 session)" in completed skills
   - Total completed sessions count increases

## Database Schema

### Session Log Object
```typescript
{
  id: string;                    // Unique session ID
  userId: string;               // User ID who watched
  userEmail: string;            // User's email
  resourceName: string;         // Name of the YouTube channel/resource
  skillName: string;            // Skill being learned
  videoUrl: string;             // YouTube URL
  resourceType: 'youtube';      // Type of resource
  watchDuration: number;        // Total watch time in seconds
  completed: boolean;           // Whether marking as complete
  status: 'in-progress' | 'completed';
  startedAt: ISO8601Date;      // When user clicked the link
  completedAt: ISO8601Date;    // When session was completed
  percentageWatched?: number;   // Optional: % of video watched
}
```

## Security

- All endpoints require JWT authentication via `verifyToken` middleware
- User can only see their own session logs
- Session logs are associated with user ID
- No cross-user data exposure

## Future Enhancements

1. **Watch Time Tracking**
   - Use browser APIs to detect how long video actually plays
   - Update session with accurate watch duration

2. **Video Completion Detection**
   - Monitor YouTube player events
   - Automatically mark 90%+ watched as fully completed

3. **Leaderboards**
   - Show top learners by skill
   - Display learning streaks

4. **Achievement Badges**
   - "Fast Learner" - Watched 5+ videos
   - "Skill Master" - Completed all resources for a skill
   - "Dedicated" - 10+ hours of watching

5. **Learning Analytics**
   - Time spent per skill
   - Most watched resources
   - Learning velocity (sessions/week)

## Testing

### Manual Testing Steps

1. **Test Session Tracking**
   ```bash
   # Login first to get token
   # Then click on a YouTube link in dashboard
   # Check session-logs.json to verify entry was created
   ```

2. **Verify API Endpoint**
   ```bash
   curl -H "Authorization: Bearer {token}" \
     http://localhost:3001/api/sessions/summary
   ```

3. **Check Progress Display**
   - Navigate to dashboard
   - Complete survey
   - Click YouTube link
   - Verify "✅ Session Completed" badge appears
   - Verify progress card updates

## Troubleshooting

| Issue | Solution |
|-------|----------|
| Sessions not tracking | Check browser console for errors, verify token is valid |
| Progress not showing | Clear browser cache, reload dashboard |
| API returning 401 | Ensure authentication token is valid and not expired |
| Badge not displaying | Check if session was actually saved in session-logs.json |

## File Changes Summary

| File | Change | Type |
|------|--------|------|
| `backend/routes/sessions.js` | NEW | Created complete session tracking routes |
| `backend/data/session-logs.json` | NEW | Created session logs storage |
| `backend/server.js` | MODIFIED | Added sessions route registration |
| `frontend/js/dashboard.js` | MODIFIED | Added YouTube tracking, progress display |

---

**Last Updated:** April 3, 2026
**Feature Status:** ✅ Complete and Production Ready
