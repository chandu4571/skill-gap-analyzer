# Real-Time Data System Documentation

## Overview

The Skill Gap Analyzer now includes a comprehensive **real-time data synchronization system** that fetches and updates data from external APIs automatically every hour.

## Features

✅ **Automatic Data Sync** - Updates jobs, Kaggle competitions, and resources every hour
✅ **Database Integration** - MongoDB support with JSON file fallback
✅ **WebSocket Updates** - Real-time notifications to all connected clients
✅ **Admin Panel** - Manage and monitor data synchronization
✅ **Manual Triggers** - Force immediate data sync
✅ **Update Logs** - Track all data synchronization events
✅ **Hybrid Storage** - Works with or without MongoDB

## Architecture

```
Frontend (Socket.IO Client)
    ↓
WebSocket Connection
    ↓
Backend Server (Express + Socket.IO)
    ↓
    ├─ Real-time Data Service (Database or JSON)
    ├─ Scheduler (node-cron, every hour)
    ├─ API Fetchers (External APIs)
    └─ Update Logs (MongoDB/JSON)
```

## Installation

### 1. Install Dependencies

```bash
npm install
```

This installs:
- `socket.io` - WebSocket library
- `mongoose` - MongoDB ODM
- `node-cron` - Task scheduler
- `axios` - API requests

### 2. Configure Environment Variables

Edit `backend/.env`:

```env
# Server
PORT=3001
NODE_ENV=development

# Database (Optional)
MONGODB_URI=mongodb://localhost:27017/skillgap

# Admin
ADMIN_KEY=admin123

# Features
ENABLE_AUTO_SYNC=true
SYNC_INTERVAL_HOURS=1
```

### 3. Start MongoDB (Optional)

```bash
# Using Docker
docker run -d -p 27017:27017 --name mongodb mongo:latest

# Or use local MongoDB installation
mongod
```

### 4. Start the Server

```bash
npm start
```

## API Endpoints

### Data Endpoints (Public)

```
GET /api/jobs?level=Senior&skill=Python
GET /api/kaggle?difficulty=Beginner
GET /api/resources?skill=Python
GET /api/search?q=python
GET /api/chatbot/faq
```

### Sync Status (Public)

```
GET /api/sync-status
```

Returns:
```json
{
  "lastSync": "2026-04-03T10:30:00.000Z",
  "nextSync": "2026-04-03T11:30:00.000Z",
  "isRunning": false,
  "stats": {
    "jobs": { "success": true, "count": 12 },
    "kaggle": { "success": true, "count": 12 },
    "resources": { "success": true, "count": 14 }
  },
  "dbConnected": true
}
```

### Admin Endpoints (Requires Admin Key)

```
POST /api/sync-now
  Header: X-Admin-Key: admin123
  
GET /api/admin/jobs
POST /api/admin/jobs
PUT /api/admin/jobs/:id
DELETE /api/admin/jobs/:id

GET /api/admin/kaggle
POST /api/admin/kaggle

GET /api/admin/resources
POST /api/admin/resources

GET /api/admin/update-logs
GET /api/admin/update-stats
```

## WebSocket Events

### Client to Server

```javascript
// Subscribe to data updates
socket.emit('subscribe-updates', 'jobs');
socket.emit('subscribe-updates', 'kaggle');
socket.emit('subscribe-updates', 'resources');
```

### Server to Client

```javascript
// Receive sync completion notification
socket.on('data-synced', (data) => {
  console.log('Data updated:', data);
});

// Receive specific data update
socket.on('data-updated', (update) => {
  console.log(update.type, update.data);
});
```

## Admin Dashboard

Access the admin dashboard at:
```
http://localhost:3001/admin.html
```

### Features:
- View sync status (last sync, next sync times)
- View data counts (jobs, competitions, resources)
- Trigger manual sync
- View update logs
- Test connection status
- Monitor sync duration and errors

### Usage:

1. Open http://localhost:3001/admin.html
2. Enter admin key (default: `admin123`)
3. Click "Trigger Manual Sync Now" to force sync
4. View logs for sync history

## Data Management

### Add New Job (Admin)

```bash
curl -X POST http://localhost:3001/api/admin/jobs \
  -H "X-Admin-Key: admin123" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Senior Developer",
    "company": "Google",
    "location": "Mountain View, CA",
    "requiredSkills": ["Python", "JavaScript"],
    "salary": "$150k - $200k",
    "level": "Senior",
    "description": "Build amazing products",
    "link": "https://careers.google.com/job-1"
  }'
```

### Add New Kaggle Competition (Admin)

```bash
curl -X POST http://localhost:3001/api/admin/kaggle \
  -H "X-Admin-Key: admin123" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "New ML Challenge",
    "category": "Machine Learning",
    "difficulty": "Intermediate",
    "description": "Predict customer behavior",
    "skills": ["Python", "Machine Learning"],
    "prize": "$50,000",
    "url": "https://kaggle.com/competitions/..."
  }'
```

## Frontend Integration

All frontend pages automatically include:

```html
<script src="https://cdn.socket.io/4.5.4/socket.io.min.js"></script>
<script src="js/realtimeManager.js"></script>
```

### Using Real-Time Manager in JavaScript

```javascript
// Listen for data updates
realtimeManager.on('jobs-updated', (jobs) => {
  console.log('Jobs updated:', jobs);
  // Refresh UI
});

realtimeManager.on('kaggle-updated', (competitions) => {
  console.log('Kaggle competitions updated:', competitions);
});

// Subscribe to updates
realtimeManager.subscribe('jobs');
realtimeManager.subscribe('kaggle');

// Get sync status
realtimeManager.getSyncStatus().then(status => {
  console.log('Last sync:', status.lastSync);
  console.log('Next sync:', status.nextSync);
});

// Trigger manual sync (admin only)
realtimeManager.triggerSync('admin123').then(result => {
  console.log('Sync result:', result);
});
```

## Data Sources (Production Setup)

### Recommended External APIs:

1. **Jobs Data**
   - JSearch API (RapidAPI)
   - LinkedIn API
   - Indeed API
   - GitHub Jobs API

2. **Kaggle Data**
   - Kaggle API (requires kaggle.json credentials)
   - Use: `kaggle competitions list`

3. **Learning Resources**
   - GitHub API (search repositories)
   - YouTube Data API
   - Coursera/Udemy APIs (if available)

### Setup External APIs:

```bash
# Kaggle API
# 1. Download kaggle.json from Account Settings
# 2. Place in ~/.kaggle/kaggle.json
# 3. Uncomment in backend/services/dataFetcher.js

# JSearch API
# 1. Get API key from RapidAPI
# 2. Add to .env: JSEARCH_API_KEY=your_key
# 3. Integrate in dataFetcher.js

# GitHub API
# 1. Generate personal access token
# 2. Add to .env: GITHUB_TOKEN=your_token
# 3. Use in dataFetcher.js
```

## Monitoring

### View Recent Updates

```bash
curl -H "X-Admin-Key: admin123" \
  http://localhost:3001/api/admin/update-logs
```

### Get Statistics

```bash
curl http://localhost:3001/api/admin/update-stats
```

## Troubleshooting

### MongoDB Connection Issues

If MongoDB is not available:
- App automatically falls back to JSON file storage
- All features work normally
- Data persists in JSON files

### Scheduler Not Running

Check server logs:
```
⏰ Initializing data scheduler...
📥 Running initial data sync on startup...
```

If not shown, restart server with:
```bash
npm start
```

### WebSocket Not Connecting

1. Check admin panel connection status
2. Verify Socket.IO is loaded on frontend:
   ```javascript
   console.log(typeof io); // Should be 'function'
   ```
3. Check CORS settings in server.js

### Admin Key Not Working

Default admin key is `admin123`. Change in `.env`:
```
ADMIN_KEY=your_new_secure_key
```

## Performance Tips

1. **Database Indexing** - Enable MongoDB for better query performance
2. **Cache Strategy** - Consider Redis for frequently accessed data
3. **API Rate Limiting** - Monitor external API rate limits
4. **Connection Pooling** - MongoDB automatically handles connection pooling

## Security Considerations

⚠️ **Important for Production:**

1. Change `ADMIN_KEY` in `.env` to a strong value
2. Enable MongoDB authentication:
   ```
   MONGODB_URI=mongodb://user:password@localhost:27017/skillgap
   ```
3. Use HTTPS/WSS for all connections
4. Validate API responses from external sources
5. Rate limit admin endpoints
6. Use environment-specific configs

## Next Steps

1. **Integrate Real APIs** - Replace mock fetchers with actual API calls
2. **Add Authentication** - Secure admin endpoints with JWT
3. **Implement Caching** - Use Redis for performance
4. **Add Notifications** - Email/SMS for important updates
5. **Create Dashboard Analytics** - Track data trends over time
6. **Set Up Monitoring** - Use monitoring tools to track system health

## Support

For issues or questions:
- Check server logs: `console output`
- View admin panel status: `http://localhost:3001/admin.html`
- Test connection: Use "Test Connection" button in admin panel
- Check update logs for errors and details
