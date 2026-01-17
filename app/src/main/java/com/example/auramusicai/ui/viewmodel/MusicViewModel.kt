package com.example.auramusicai.ui.viewmodel

import android.app.Application
import android.content.Context
import android.media.AudioAttributes
import android.media.MediaPlayer
import android.util.Log
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.lifecycle.AndroidViewModel
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.example.auramusicai.data.AIRecommender
import com.example.auramusicai.data.LocalDataSource
import com.example.auramusicai.data.RealSongsData
import com.example.auramusicai.data.models.Music
import com.example.auramusicai.data.models.Playlist
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.launch
import java.util.Calendar
import java.util.UUID

/**
 * Main ViewModel for managing music app state with REAL audio playback
 */
class MusicViewModel(application: Application) : AndroidViewModel(application) {
    
    private val TAG = "MusicViewModel"
    
    // MediaPlayer for REAL audio playback
    private var mediaPlayer: MediaPlayer? = null
    private var isPreparing = false
    
    // UI State
    private val _uiState = MutableStateFlow(MusicUiState())
    val uiState: StateFlow<MusicUiState> = _uiState.asStateFlow()
    
    // Current playing song
    private val _currentSong = MutableStateFlow<Music?>(null)
    val currentSong: StateFlow<Music?> = _currentSong.asStateFlow()
    
    // Playback state
    private val _isPlaying = MutableStateFlow(false)
    val isPlaying: StateFlow<Boolean> = _isPlaying.asStateFlow()
    
    // Current progress (0-100)
    private val _playbackProgress = MutableStateFlow(0f)
    val playbackProgress: StateFlow<Float> = _playbackProgress.asStateFlow()
    
    // Playback progression job for UI updates
    private var progressionJob: kotlinx.coroutines.Job? = null
    
    // Real audio position tracking job
    private var audioPositionJob: kotlinx.coroutines.Job? = null
    
    // Favorites
    private val _favorites = MutableStateFlow<Set<String>>(emptySet())
    val favorites: StateFlow<Set<String>> = _favorites.asStateFlow()
    
    // Recently played
    private val _recentlyPlayed = MutableStateFlow<List<Music>>(emptyList())
    val recentlyPlayed: StateFlow<List<Music>> = _recentlyPlayed.asStateFlow()
    
    // Current playlist
    private val _currentPlaylist = MutableStateFlow<List<Music>>(emptyList())
    val currentPlaylist: StateFlow<List<Music>> = _currentPlaylist.asStateFlow()
    
    // Settings
    private val _isDarkTheme = MutableStateFlow(true)
    val isDarkTheme: StateFlow<Boolean> = _isDarkTheme.asStateFlow()
    
    private val _isAIRecommendationEnabled = MutableStateFlow(true)
    val isAIRecommendationEnabled: StateFlow<Boolean> = _isAIRecommendationEnabled.asStateFlow()
    
    init {
        loadInitialData()
    }
    
    /**
     * Load initial app data
     */
    private fun loadInitialData() {
        viewModelScope.launch {
            _uiState.value = _uiState.value.copy(
                isLoading = true
            )
            
            // Real Indian songs data
            val sampleSongs = RealSongsData.allSongs
            
            // Simulate loading delay
            kotlinx.coroutines.delay(500)
            
            val allPlaylists = LocalDataSource.getAllPlaylists()
            val allSongs = LocalDataSource.getAllSongs()
            val aiPlaylists = getAIRecommendations()
            
            _uiState.value = _uiState.value.copy(
                isLoading = false,
                allPlaylists = allPlaylists,
                allSongs = allSongs,
                recommendedPlaylists = RealSongsData.recommendedPlaylists,
                trendingSongs = RealSongsData.trendingSongs
            )
        }
    }
    
    /**
     * Get AI-based recommendations
     */
    private fun getAIRecommendations(): List<Playlist> {
        val hour = Calendar.getInstance().get(Calendar.HOUR_OF_DAY)
        val timeBasedPlaylist = AIRecommender.getTimeBasedPlaylist(hour)
        val discoveryPlaylist = AIRecommender.getDiscoveryPlaylist()
        
        val personalizedPlaylists = AIRecommender.getRecommendedPlaylists(
            _recentlyPlayed.value,
            _favorites.value.mapNotNull { LocalDataSource.getSongById(it) }
        )
        
        return listOf(timeBasedPlaylist, discoveryPlaylist) + personalizedPlaylists
    }

    /**
     * Create a smart playlist based on mood and genre
     */
    fun createSmartPlaylist(mood: String, genre: String) {
        viewModelScope.launch {
            val allSongs = LocalDataSource.getAllSongs()

            // 1. Filter by mood and genre
            val filteredSongs = allSongs.filter {
                it.mood.equals(mood, ignoreCase = true) &&
                it.genre.equals(genre, ignoreCase = true)
            }

            // 2. Rank by play count and shuffle for variety
            val rankedAndShuffled = filteredSongs.sortedByDescending { it.playCount }.shuffled()

            // 3. Select 15 songs
            val selectedSongs = rankedAndShuffled.take(15)

            // 4. Generate 3 variations
            val variations = (1..3).map { index ->
                val shuffledVariation = selectedSongs.shuffled()
                val playlistName = "Chill LoFi Vibes $index"
                Playlist(
                    id = UUID.randomUUID().toString(),
                    name = playlistName,
                    description = "A smart playlist with $mood and $genre vibes.",
                    songs = shuffledVariation,
                    isAIRecommended = true,
                    category = "Smart"
                )
            }

            // 5. Add to UI state
            val currentPlaylists = _uiState.value.allPlaylists.toMutableList()
            currentPlaylists.addAll(0, variations)
            _uiState.value = _uiState.value.copy(
                allPlaylists = currentPlaylists
            )
        }
    }
    
    /**
     * Play a song with REAL audio playback using MediaPlayer
     */
    fun playSong(song: Music, playlist: List<Music> = emptyList()) {
        Log.d(TAG, "Playing song: ${song.title}")
        
        _currentSong.value = song
        _playbackProgress.value = 0f
        
        if (playlist.isNotEmpty()) {
            _currentPlaylist.value = playlist
        }
        
        // Add to recently played
        val updatedRecent = (_recentlyPlayed.value.toMutableList().apply {
            removeAll { it.id == song.id }
            add(0, song)
        }).take(20)
        _recentlyPlayed.value = updatedRecent
        
        // Initialize and play with MediaPlayer
        prepareAndPlayAudio(song)
    }
    
    /**
     * Prepare and play audio using MediaPlayer
     */
    private fun prepareAndPlayAudio(song: Music) {
        try {
            // Release previous MediaPlayer
            releaseMediaPlayer()
            
            // Create new MediaPlayer
            mediaPlayer = MediaPlayer().apply {
                setAudioAttributes(
                    AudioAttributes.Builder()
                        .setContentType(AudioAttributes.CONTENT_TYPE_MUSIC)
                        .setUsage(AudioAttributes.USAGE_MEDIA)
                        .build()
                )
                
                // Use sample audio URL (royalty-free music for demo)
                // In production, use real audioUrl from song
                val audioUrl = if (song.audioUrl.isNotEmpty()) {
                    song.audioUrl
                } else {
                    // Use Jamendo free music API for demo
                    "https://prod-1.storage.jamendo.com/?trackid=1838534&format=mp32&from=app-devsite"
                }
                
                setDataSource(audioUrl)
                
                setOnPreparedListener { mp ->
                    Log.d(TAG, "MediaPlayer prepared, starting playback")
                    isPreparing = false
                    mp.start()
                    _isPlaying.value = true
                    
                    // Start tracking actual audio position
                    startAudioPositionTracking()
                }
                
                setOnCompletionListener {
                    Log.d(TAG, "Playback completed")
                    _isPlaying.value = false
                    _playbackProgress.value = 100f
                    playNext()
                }
                
                setOnErrorListener { mp, what, extra ->
                    Log.e(TAG, "MediaPlayer error: what=$what, extra=$extra")
                    isPreparing = false
                    _isPlaying.value = false
                    
                    // Fallback to simulation mode on error
                    startPlaybackProgression(song.duration)
                    true
                }
                
                isPreparing = true
                prepareAsync()
            }
            
        } catch (e: Exception) {
            Log.e(TAG, "Error preparing audio", e)
            isPreparing = false
            _isPlaying.value = false
            
            // Fallback to simulation mode
            _isPlaying.value = true
            startPlaybackProgression(song.duration)
        }
    }
    
    /**
     * Track actual audio position from MediaPlayer
     */
    private fun startAudioPositionTracking() {
        audioPositionJob?.cancel()
        
        audioPositionJob = viewModelScope.launch {
            while (_isPlaying.value) {
                try {
                    mediaPlayer?.let { mp ->
                        if (mp.isPlaying) {
                            val currentPosition = mp.currentPosition
                            val duration = mp.duration
                            if (duration > 0) {
                                _playbackProgress.value = (currentPosition.toFloat() / duration * 100f).coerceIn(0f, 100f)
                            }
                        }
                    }
                } catch (e: Exception) {
                    Log.e(TAG, "Error tracking position", e)
                }
                kotlinx.coroutines.delay(100L) // Update every 100ms for smooth progress
            }
        }
    }
    
    /**
     * Release MediaPlayer resources
     */
    private fun releaseMediaPlayer() {
        try {
            audioPositionJob?.cancel()
            progressionJob?.cancel()
            
            mediaPlayer?.apply {
                if (isPlaying) {
                    stop()
                }
                reset()
                release()
            }
            mediaPlayer = null
        } catch (e: Exception) {
            Log.e(TAG, "Error releasing MediaPlayer", e)
        }
    }
    
    /**
     * Start automatic playback progression
     */
    private fun startPlaybackProgression(durationSeconds: Int) {
        // Cancel existing progression job
        progressionJob?.cancel()
        
        progressionJob = viewModelScope.launch {
            val totalDuration = durationSeconds * 1000L // Convert to milliseconds
            val updateInterval = 1000L // Update every second
            val progressStep = 100f / durationSeconds
            
            while (_playbackProgress.value < 100f && _isPlaying.value) {
                kotlinx.coroutines.delay(updateInterval)
                if (_isPlaying.value) {
                    _playbackProgress.value = (_playbackProgress.value + progressStep).coerceAtMost(100f)
                }
            }
            
            // Auto-play next song when current finishes
            if (_playbackProgress.value >= 100f) {
                playNext()
            }
        }
    }
    
    /**
     * Toggle play/pause with MediaPlayer control
     */
    fun togglePlayPause() {
        try {
            mediaPlayer?.let { mp ->
                if (mp.isPlaying) {
                    mp.pause()
                    _isPlaying.value = false
                    audioPositionJob?.cancel()
                    Log.d(TAG, "Playback paused")
                } else {
                    mp.start()
                    _isPlaying.value = true
                    startAudioPositionTracking()
                    Log.d(TAG, "Playback resumed")
                }
            } ?: run {
                // Fallback if MediaPlayer not available
                _isPlaying.value = !_isPlaying.value
                
                if (_isPlaying.value && _currentSong.value != null) {
                    if (_playbackProgress.value < 100f) {
                        startPlaybackProgression(_currentSong.value!!.duration)
                    }
                } else {
                    progressionJob?.cancel()
                }
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error toggling play/pause", e)
        }
    }
    
    /**
     * Play next song in playlist
     */
    fun playNext() {
        val playlist = _currentPlaylist.value
        val currentIndex = playlist.indexOfFirst { it.id == _currentSong.value?.id }
        
        if (currentIndex != -1 && currentIndex < playlist.size - 1) {
            playSong(playlist[currentIndex + 1], playlist)
        }
    }
    
    /**
     * Play previous song in playlist
     */
    fun playPrevious() {
        val playlist = _currentPlaylist.value
        val currentIndex = playlist.indexOfFirst { it.id == _currentSong.value?.id }
        
        if (currentIndex > 0) {
            playSong(playlist[currentIndex - 1], playlist)
        }
    }
    
    /**
     * Seek to position (0-100) with MediaPlayer control
     */
    fun seekTo(progress: Float) {
        val targetProgress = progress.coerceIn(0f, 100f)
        _playbackProgress.value = targetProgress
        
        try {
            mediaPlayer?.let { mp ->
                val duration = mp.duration
                if (duration > 0) {
                    val position = (duration * targetProgress / 100f).toInt()
                    mp.seekTo(position)
                    Log.d(TAG, "Seeked to $position ms")
                }
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error seeking", e)
        }
    }
    
    /**
     * Toggle favorite status of a song
     */
    fun toggleFavorite(songId: String) {
        val currentFavorites = _favorites.value.toMutableSet()
        if (currentFavorites.contains(songId)) {
            currentFavorites.remove(songId)
        } else {
            currentFavorites.add(songId)
        }
        _favorites.value = currentFavorites
    }
    
    /**
     * Check if a song is favorite
     */
    fun isFavorite(songId: String): Boolean {
        return _favorites.value.contains(songId)
    }
    
    /**
     * Get favorite songs
     */
    fun getFavoriteSongs(): List<Music> {
        return _favorites.value.mapNotNull { LocalDataSource.getSongById(it) }
    }
    
    /**
     * Search songs
     */
    fun searchSongs(query: String) {
        viewModelScope.launch {
            if (query.isBlank()) {
                _uiState.value = _uiState.value.copy(searchResults = emptyList())
                return@launch
            }
            
            val results = LocalDataSource.searchSongs(query)
            _uiState.value = _uiState.value.copy(searchResults = results)
        }
    }
    
    /**
     * Clear search
     */
    fun clearSearch() {
        _uiState.value = _uiState.value.copy(searchResults = emptyList())
    }
    
    /**
     * Get playlist by ID
     */
    fun getPlaylistById(id: String): Playlist? {
        return LocalDataSource.getPlaylistById(id)
    }
    
    /**
     * Toggle dark theme
     */
    fun toggleTheme() {
        _isDarkTheme.value = !_isDarkTheme.value
    }
    
    /**
     * Toggle AI recommendations
     */
    fun toggleAIRecommendations() {
        _isAIRecommendationEnabled.value = !_isAIRecommendationEnabled.value
        if (_isAIRecommendationEnabled.value) {
            loadInitialData() // Refresh recommendations
        }
    }
    
    /**
     * Load favorites from SharedPreferences
     */
    fun loadFavorites(context: Context) {
        viewModelScope.launch {
            val prefs = context.getSharedPreferences("aura_music_prefs", Context.MODE_PRIVATE)
            val favoritesString = prefs.getString("favorites", "")
            if (!favoritesString.isNullOrEmpty()) {
                _favorites.value = favoritesString.split(",").toSet()
            }
        }
    }
    
    /**
     * Save favorites to SharedPreferences
     */
    fun saveFavorites(context: Context) {
        viewModelScope.launch {
            val prefs = context.getSharedPreferences("aura_music_prefs", Context.MODE_PRIVATE)
            prefs.edit().putString("favorites", _favorites.value.joinToString(",")).apply()
        }
    }
    
    /**
     * Clean up MediaPlayer when ViewModel is destroyed
     */
    override fun onCleared() {
        super.onCleared()
        Log.d(TAG, "ViewModel cleared, releasing MediaPlayer")
        releaseMediaPlayer()
    }
}

/**
 * UI State data class
 */
data class MusicUiState(
    val isLoading: Boolean = false,
    val allPlaylists: List<Playlist> = emptyList(),
    val allSongs: List<Music> = emptyList(),
    val recommendedPlaylists: List<Playlist> = emptyList(),
    val trendingSongs: List<Music> = emptyList(),
    val searchResults: List<Music> = emptyList(),
    val error: String? = null
)
