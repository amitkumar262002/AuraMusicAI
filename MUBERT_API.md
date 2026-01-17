# 🎵 Mubert AI Music API v3 - Integration Guide

## 📋 Table of Contents
- [Overview](#overview)
- [Authentication](#authentication)
- [API Endpoints](#api-endpoints)
- [Track Generation](#track-generation)
- [Music Streaming](#music-streaming)
- [Music Library](#music-library)
- [Advanced Features](#advanced-features)

---

## 🌐 Overview

**Base URL**: `https://music-api.mubert.com/api/v3/`  
**Stream URL**: `https://stream.mubert.com/b2b/v3/`  
**Format**: JSON over HTTPS  
**API Version**: v3

### Key Features
- ✅ AI-powered track generation
- ✅ Text-to-music (TTM)
- ✅ Image-to-music (ITM)
- ✅ Real-time music streaming
- ✅ 10,000+ pre-generated tracks library
- ✅ Advanced track editing (stems/instruments)

---

## 🔐 Authentication

### Credential Types

#### 1. Company Credentials (Service Endpoints)
```
Headers:
  company-id: YOUR_COMPANY_ID
  license-token: YOUR_LICENSE_TOKEN
```

#### 2. Customer Credentials (Public Endpoints)
```
Headers:
  customer-id: YOUR_CUSTOMER_ID
  access-token: YOUR_ACCESS_TOKEN
```

### Example Request Format
```bash
# Service endpoint
curl -X POST "https://music-api.mubert.com/api/v3/service/customers" \
  -H "Content-Type: application/json" \
  -H "company-id: COMPANY_ID" \
  -H "license-token: LICENSE_TOKEN"

# Public endpoint
curl -X GET "https://music-api.mubert.com/api/v3/public/tracks" \
  -H "customer-id: CUSTOMER_ID" \
  -H "access-token: ACCESS_TOKEN"
```

---

## 🎛️ API Endpoints

### Service Directory (`/service/`)
| Endpoint | Method | Purpose |
|----------|--------|---------|
| `/service/licenses` | GET | Get license information |
| `/service/licenses/{id}` | GET/PUT | Manage specific license |
| `/service/customers` | GET/POST | Manage customers |
| `/service/customers/{id}` | GET/DELETE | Customer details |

### Public Directory (`/public/`)
| Endpoint | Method | Purpose |
|----------|--------|---------|
| `/public/playlists` | GET | List all channels |
| `/public/tracks` | GET/POST | Track management |
| `/public/tracks/{id}` | GET | Get track details |
| `/public/tracks/{id}/edit` | POST | Edit tracks |
| `/public/tracks/{id}/similar` | POST | Generate similar |
| `/public/streaming/get-link` | GET | Get stream URL |
| `/public/streaming/set-intensity` | POST | Change intensity |
| `/public/streaming/set-loop-state` | POST | Toggle loop |
| `/public/streaming/restart` | POST | Restart stream |
| `/public/music-library/params` | GET | Library filters |
| `/public/music-library/tracks` | GET | Browse library |

---

## 🎵 Track Generation

### 1. Channel-Based Generation

Generate music from predefined channels.

```bash
POST /public/tracks
```

**Request:**
```json
{
  "playlist_index": "1.0.0",
  "duration": 120,
  "bitrate": 320,
  "format": "mp3",
  "intensity": "high",
  "mode": "track",
  "bpm": 120,
  "key": "C#"
}
```

**Parameters:**
- `playlist_index` *(required)*: Channel index (e.g., "1.0.0")
- `duration` *(required)*: Track length in seconds
- `bitrate` *(optional)*: 32, 96, 128, 192, 256, 320 (default: 128)
- `format` *(optional)*: "mp3" or "wav" (default: "mp3")
- `intensity` *(optional)*: "low", "medium", "high" (default: "high")
- `mode` *(optional)*: "track", "loop", "jingle", "mix" (default: "track")
- `bpm` *(optional)*: Beats per minute (channel-specific range)
- `key` *(optional)*: Music key (e.g., "C", "Dm", "F#")

**Mode Descriptions:**
- `track`: Complete composition with intro, drops, breaks, outro
- `loop`: Seamless looping track
- `jingle`: Short track (up to 40s) with fixed structure
- `mix`: DJ-style track blending

**Response:**
```json
{
  "data": {
    "id": "TRACK_ID",
    "session_id": "SESSION_ID",
    "playlist_index": "1.0.0",
    "duration": 120,
    "intensity": "high",
    "mode": "track",
    "key": "C#",
    "bpm": 120,
    "generations": [
      {
        "session_id": "GEN_SESSION_ID",
        "format": "mp3",
        "bitrate": 320,
        "status": "processing",
        "generated_at": null,
        "expired_at": null,
        "created_at": "2025-01-14T00:00:00Z",
        "url": null
      }
    ]
  }
}
```

**Status Values:**
- `processing`: Track is being generated
- `done`: Track is ready (url will be available)
- `failed`: Generation failed

---

### 2. Text-to-Music (TTM)

Generate music from text descriptions.

```bash
POST /public/tracks
```

**Request:**
```json
{
  "prompt": "Upbeat electronic dance music with heavy bass and energetic synths",
  "duration": 90,
  "bitrate": 192,
  "format": "mp3",
  "intensity": "medium",
  "mode": "track"
}
```

**Parameters:**
- `prompt` *(required)*: Text description (max 200 characters, English)
- `duration` *(required)*: Track length in seconds
- Other parameters same as channel-based generation

**Example Prompts:**
- "Calm ambient music for meditation and relaxation"
- "Aggressive rock with heavy guitars and drums"
- "Lo-fi hip hop with vinyl crackle, perfect for studying"
- "Epic orchestral soundtrack for action scenes"

---

### 3. Image-to-Music (ITM)

Generate music from image analysis.

```bash
POST /public/tracks
```

**Request (multipart/form-data):**
```bash
curl -X POST "https://music-api.mubert.com/api/v3/public/tracks" \
  -H "customer-id: CUSTOMER_ID" \
  -H "access-token: ACCESS_TOKEN" \
  -F "image=@/path/to/image.jpg" \
  -F "duration=60" \
  -F "bitrate=128" \
  -F "mode=track" \
  -F "intensity=medium" \
  -F "format=mp3"
```

**Parameters:**
- `image` *(required)*: JPEG/PNG image (max 10 MB)
- `duration` *(required)*: Track length in seconds
- Other parameters same as channel-based generation

---

### 4. Get Track Status

```bash
GET /public/tracks/{TRACK_ID}
```

**Response:**
```json
{
  "data": {
    "id": "TRACK_ID",
    "status": "done",
    "generations": [
      {
        "format": "mp3",
        "bitrate": 320,
        "status": "done",
        "generated_at": "2025-01-14T00:05:00Z",
        "expired_at": "2025-01-14T15:00:00Z",
        "url": "https://download.url/track.mp3"
      }
    ]
  }
}
```

---

## 🎧 Music Streaming

### 1. Get Streaming Link

```bash
GET /public/streaming/get-link
```

**Request:**
```json
{
  "playlist_index": "3.0.0",
  "bitrate": 320,
  "intensity": "medium",
  "type": "http"
}
```

**Parameters:**
- `playlist_index` *(required)*: Channel to stream
- `bitrate` *(optional)*: 32-320 kbps
- `intensity` *(optional)*: "low", "medium", "high"
- `type` *(optional)*: "http" or "webrtc"

**Response:**
```json
{
  "data": {
    "link": "https://stream.mubert.com/b2b/v3?customer_id=ID&access_token=TOKEN&playlist=3.0.0&bitrate=320&intensity=medium"
  }
}
```

---

### 2. Control Stream Intensity

```bash
POST /public/streaming/set-intensity
```

**Request:**
```json
{
  "intensity": "high"
}
```

Changes arrangement complexity without breaking the stream.

---

### 3. Loop Mode

```bash
POST /public/streaming/set-loop-state
```

**Request:**
```json
{
  "loop": "on",
  "time": 120
}
```

**Parameters:**
- `loop`: "on" or "off"
- `time` *(optional)*: Current playback time in seconds

---

### 4. Restart Stream

```bash
POST /public/streaming/restart
```

Starts a new melody on the same stream URL.

---

## 📚 Music Library

### 1. Get Library Parameters

```bash
GET /public/music-library/params
```

**Response:**
```json
[
  {
    "param": "bpm",
    "values": [
      { "value": "100", "tracks_count": 684 },
      { "value": "120", "tracks_count": 1250 }
    ]
  },
  {
    "param": "genres",
    "values": [
      { "value": "Electronic", "tracks_count": 2400 },
      { "value": "Ambient", "tracks_count": 1800 }
    ]
  }
]
```

**Available Parameters:**
- `activities`: Meditation, Workout, Study, etc.
- `bpm`: 60-180
- `genres`: Electronic, Ambient, Rock, etc.
- `themes`: Corporate, Cinematic, Gaming, etc.
- `duration`: 15s to 1500s

---

### 2. Filter Library Tracks

```bash
GET /public/music-library/params?bpm=120&genres=Nu%20Disco
```

Returns filtered parameter lists showing available options.

---

### 3. Browse Library Tracks

```bash
GET /public/music-library/tracks?bpm=120&genres=Nu%20Disco&duration=180
```

**Response:**
```json
{
  "data": [
    {
      "id": "TRACK_ID",
      "session_id": "SESSION_ID",
      "duration": 180,
      "bpm": 120,
      "key": "G",
      "generations": [
        {
          "format": "mp3",
          "bitrate": 320,
          "status": "done",
          "url": "https://download.url/track.mp3"
        }
      ]
    }
  ],
  "meta": {
    "offset": 0,
    "limit": 100,
    "total": 64
  }
}
```

**Query Parameters:**
- `bpm`: Filter by BPM
- `genres`: Filter by genre
- `activities`: Filter by activity
- `themes`: Filter by theme
- `duration`: Filter by duration
- `limit`: Results per page (default: 100)
- `offset`: Pagination offset

---

## 🎯 Advanced Features

### 1. Generate Similar Track

```bash
POST /public/tracks/{TRACK_ID}/similar
```

**Request:**
```json
{
  "duration": 90,
  "bitrate": 192,
  "format": "mp3",
  "intensity": "high",
  "mode": "track"
}
```

Creates a similar but unique variation of an existing track.

---

### 2. Edit Track

#### Change Parameters
```bash
POST /public/tracks/{TRACK_ID}/edit
```

```json
{
  "duration": 90,
  "bitrate": 256,
  "format": "wav",
  "intensity": "high"
}
```

---

#### Replace Instruments

**Available Instruments:**
- DRUMS, PERCS, HATS, CLAPS
- BASS
- MIDS, LEADS, PADS
- VOCALS
- FX, RISER, IMPACT

**Available Stems:**
- DRUMS (includes DRUMS, PERCS, HATS, CLAPS)
- BASS
- LEADS (includes MIDS, LEADS, PADS)
- VOCALS
- FX (includes FX, RISER, IMPACT)

**Replace Instrument:**
```json
{
  "replace_instruments": ["HATS", "PADS"]
}
```

**Replace Stem:**
```json
{
  "replace_stems": ["DRUMS"]
}
```

**Delete Instrument:**
```json
{
  "delete_instruments": ["PERCS", "FX"]
}
```

**Delete Stem:**
```json
{
  "delete_stems": ["BASS", "FX"]
}
```

---

## 📊 License Management

### Get License Info

```bash
GET /service/licenses/{LICENSE_ID}
```

**Response includes:**
- Features enabled (track, ttm, itm, streaming)
- Supported bitrates/formats/intensities
- Usage limits (daily/monthly/total)
- Track expiration time
- Customer count limits

**Key Limits:**
- `max_track_duration`: Maximum track length
- `max_concurrent_track_generations`: Parallel generations
- `total_tracks_count_limit`: Total tracks created
- `monthly_tracks_count_limit`: Monthly track limit
- `customers_count_limit`: Maximum customers

**Limit Value:**
- `-1`: Unlimited
- `>0`: Specific limit

---

## 🔔 Webhooks

### Enable Webhook

```bash
PUT /service/licenses/{LICENSE_ID}
```

**Request:**
```json
{
  "webhook_url": "https://your-server.com/webhook",
  "webhook_enabled": true
}
```

### Webhook Payload

Receives track model when generation completes:

```json
{
  "id": "TRACK_ID",
  "session_id": "SESSION_ID",
  "duration": 61,
  "intensity": "high",
  "mode": "track",
  "key": "A#",
  "bpm": 120,
  "generations": [
    {
      "session_id": "GEN_SESSION_ID",
      "format": "mp3",
      "bitrate": 128,
      "status": "done",
      "generated_at": "2025-01-14T00:05:00Z",
      "expired_at": "2025-01-15T00:05:00Z",
      "url": "https://download.url/track.mp3"
    }
  ]
}
```

---

## 🎼 Playlist Indexes

### Channel Structure

Format: `category_id.group_id.channel_id`

**Examples:**
- `1.0.0`: Specific channel
- `1.0`: All channels in group 1
- `1`: Entire category 1

### Get All Channels

```bash
GET /public/playlists
```

**Response:**
```json
{
  "data": [
    {
      "playlist_index": "3.0.0",
      "category": "Calm",
      "group": "Ambient",
      "channel": "Meditation",
      "params": [
        {
          "bpm": { "gt": 45, "lt": 83 },
          "keys": ["C", "Cm", "D", "Dm", ...]
        }
      ]
    }
  ]
}
```

**BPM Range:**
- `gt`: Greater than
- `lt`: Less than

---

## 👥 Customer Management

### Create Customer

```bash
POST /service/customers
```

**Request:**
```json
{
  "custom_id": "user_12345"
}
```

**Response:**
```json
{
  "data": {
    "id": "CUSTOMER_ID",
    "custom_id": "user_12345",
    "status": "active",
    "access": {
      "customer_id": "CUSTOMER_ID",
      "token": "ACCESS_TOKEN",
      "expired_at": "2025-02-01T00:00:00Z"
    }
  }
}
```

---

### Get Customers

```bash
GET /service/customers?limit=10&offset=0
```

---

### Get Customer by ID

```bash
GET /service/customers/{CUSTOMER_ID}
GET /service/customers/custom-id/{CUSTOM_ID}
```

---

### Delete Customer

```bash
DELETE /service/customers/{CUSTOMER_ID}
```

Returns `204 No Content` on success.

---

## 🚀 Best Practices

### 1. Error Handling
```dart
try {
  final response = await api.generateTrack(...);
  if (response.statusCode == 200) {
    // Success
  }
} catch (e) {
  // Handle network errors
}
```

### 2. Track Status Polling
```dart
// Poll every 3-5 seconds
while (track.status != 'done') {
  await Future.delayed(Duration(seconds: 3));
  track = await api.getTrackStatus(trackId);
}
```

### 3. Use Webhooks (Recommended)
Instead of polling, set up webhooks for real-time notifications.

### 4. Cache Track URLs
Track URLs expire after `track_expiration_time` (typically 15 minutes). Cache locally if needed.

### 5. Respect Rate Limits
Monitor your license limits and implement appropriate throttling.

---

## 📝 Response Codes

| Code | Meaning |
|------|---------|
| 200 | Success |
| 201 | Created |
| 204 | No Content (Success) |
| 400 | Bad Request |
| 401 | Unauthorized |
| 403 | Forbidden |
| 404 | Not Found |
| 429 | Rate Limit Exceeded |
| 500 | Server Error |

---

## 🔗 Resources

- **API Base**: https://music-api.mubert.com/api/v3/
- **Swagger Docs**: https://music-api.mubert.com/api/v3/swagger
- **Contact**: business@mubert.com

---

## ⚠️ Important Notes

1. **Track Expiration**: Generated tracks expire after a set time (check license)
2. **Download Immediately**: Download and cache tracks before expiration
3. **Limit Monitoring**: Track your usage against license limits
4. **BPM/Key Validation**: Check channel params before generation
5. **Image Size**: Max 10 MB for image-to-music
6. **Prompt Length**: Max 200 characters for text-to-music
7. **Concurrent Generations**: Respect max_concurrent_track_generations limit

---

<div align="center">

**Made with 🎵 by AuraMusixAI Team**

</div>
