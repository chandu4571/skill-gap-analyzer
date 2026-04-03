# 🚀 YouTube Tracking Feature - Quick Start Guide

## How to Use

### For End Users

#### Step 1: Login & Complete Survey
1. Open http://localhost:3001
2. Login with your credentials
3. Complete the skill assessment survey

#### Step 2: Dashboard with Resources
1. View your personalized learning resources on the dashboard
2. Each skill shows recommended YouTube channels

#### Step 3: Watch & Track
1. Click on any YouTube resource link (e.g., "Code with Harry")
2. The system automatically tracks that you started watching
3. Video opens in a new tab
4. A success notification appears: "📹 Watching 'Code with Harry' for Python!"

#### Step 4: Check Your Progress
1. Return to the dashboard
2. Scroll down to see **"📊 Your Learning Progress"** section
3. View:
   - **Total Sessions Started** - Count of videos clicked
   - **Sessions Completed ✅** - Count of completed sessions (in green)
   - **Completed Skills** - List of skills with badges showing completed sessions

### Visual Indicators

#### Session Started (while watching)
```
📹 Watching "Code with Harry" for Python!
┌─────────────────────────────────────────┐
│ ▶️ YouTube | FREE                       │
│ Code with Harry                         │
│ Complete Python tutorials for beginners │
│ [Open Resource →]                       │
└─────────────────────────────────────────┘
```

#### Session Completed (after watching)
```
📚 Python (Gap: 1.5)  ✅ Session Completed
┌───────────────────────────────────────────┐
│ ▶️ YouTube | FREE                         │
│ Code with Harry                           │
│ Complete Python tutorials for beginners   │
│ [Open Resource →]                         │
└───────────────────────────────────────────┘
```

#### Progress Dashboard
```
📊 Your Learning Progress
┌──────────────────────────────────────┐
│         5          │         3        │
│ Total Sessions     │  Sessions        │
│ Started            │  Completed ✅    │
├──────────────────────────────────────┤
│ Completed Skills:                    │
│ ✅ Python (2 sessions)               │
│ ✅ JavaScript (1 session)            │
└──────────────────────────────────────┘
```

---

## For Developers

### API Usage

#### Track a Video (Called Automatically)
```bash
curl -X POST http://localhost:3001/api/sessions/track-video \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "resourceName": "Code with Harry",
    "skillName": "Python",
    "videoUrl": "https://www.youtube.com/@CodeWithHarry",
    "watchDuration": 0
  }'
```

#### Get Your Learning Summary
```bash
curl http://localhost:3001/api/sessions/summary \
  -H "Authorization: Bearer YOUR_TOKEN"
```

#### Check if a Skill is Complete
```bash
curl http://localhost:3001/api/sessions/check-completion/Python \
  -H "Authorization: Bearer YOUR_TOKEN"
```

#### Get All Your Session Logs
```bash
curl http://localhost:3001/api/sessions/user \
  -H "Authorization: Bearer YOUR_TOKEN"
```

### Example Response
```json
{
  "totalSessions": 5,
  "completedSessions": 3,
  "skillCompletion": [
    {
      "skill": "Python",
      "sessionsStarted": 2,
      "sessionsCompleted": 2,
      "totalWatchTime": 7200,
      "resources": ["Code with Harry", "Tech with Tim"]
    }
  ],
  "recentActivity": [...]
}
```

---

## File Locations

| Component | Location |
|-----------|----------|
| Backend Routes | `backend/routes/sessions.js` |
| Frontend Logic | `frontend/js/dashboard.js` |
| Data Storage | `backend/data/session-logs.json` |
| Documentation | `YOUTUBE_TRACKING_FEATURE.md` |
| API Tests | `test-youtube-tracking.js` |

---

## Testing the Feature

### Automated Test
```bash
cd backend/..
node test-youtube-tracking.js
```

### Manual Testing
1. Open Chrome DevTools (F12)
2. Go to Console tab
3. Login to the app
4. Complete survey
5. Click on YouTube link
6. In Console, check for: `✅ YouTube session tracked: session_1712667234567`
7. Check `Network` tab to see POST to `/api/sessions/track-video`

### Verify Data Storage
```bash
# Check session logs JSON
cat backend/data/session-logs.json
```

Expected output:
```jsonlines
[
  {
    "id": "session_1712667234567",
    "userId": "user_123",
    "resourceName": "Code with Harry",
    "skillName": "Python",
    "videoUrl": "https://www.youtube.com/@CodeWithHarry",
    "status": "completed",
    "startedAt": "2026-04-03T14:00:34.567Z"
  }
]
```

---

## Troubleshooting

### Session not tracking
**Problem:** Clicked YouTube link but no notification appeared
**Solution:**
1. Check browser console (F12 → Console)
2. Ensure you're logged in (valid token)
3. Check network tab for failed requests
4. Verify session-logs.json exists

### Progress not showing
**Problem:** Sessions tracked but progress dashboard doesn't update
**Solution:**
1. Refresh dashboard (F5)
2. Clear browser cache (Ctrl+Shift+Delete)
3. Check if session-logs.json has entries
4. Verify user ID matches in logs

### API returning 401
**Problem:** "Invalid or expired token" error
**Solution:**
1. Logout and login again
2. Check JWT token in localStorage
3. Verify token hasn't expired
4. Try in incognito window to test fresh session

---

## Key Features at a Glance

| Feature | Status | Location |
|---------|--------|----------|
| Auto-track YouTube views | ✅ Active | `setupYouTubeTracking()` |
| Session storage | ✅ Active | `session-logs.json` |
| Progress display | ✅ Active | `displaySessionSummary()` |
| Completion badges | ✅ Active | `renderLearningResources()` |
| API endpoints | ✅ Active | `routes/sessions.js` |
| Database integration | ✅ Ready | `backend/models` |

---

## Next Steps

### Planned Enhancements
- [ ] Track actual video watch time (requires YouTube API)
- [ ] Leaderboards showing top learners
- [ ] Email notifications for milestones
- [ ] Export learning history
- [ ] Share achievements on social media
- [ ] Gamification badges

### Integration Points
- **AI Teacher**: Recommend videos based on 3D teacher conversations
- **Dashboard**: Show video recommendations as next steps
- **Admin Panel**: Monitor most-watched content
- **Certificate System**: Auto-generate certificates after skill completion

---

## Support

For issues or questions:
1. Check the `YOUTUBE_TRACKING_FEATURE.md` documentation
2. Run `test-youtube-tracking.js` to verify setup
3. Check browser console for errors
4. Review `session-logs.json` for data
5. Inspect network requests in DevTools

---

**Last Updated:** April 3, 2026  
**Feature Version:** 1.0 - Production Ready  
**Status:** ✅ Fully Functional
