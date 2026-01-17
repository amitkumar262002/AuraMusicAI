package com.example.auramusicai.data

import com.example.auramusicai.data.models.Music
import com.example.auramusicai.data.models.Playlist

/**
 * AI-based music recommender system
 * Uses rule-based logic to suggest playlists and songs based on user behavior
 */
object AIRecommender {
    
    // Use real songs data
    private val allSongs = RealSongsData.allSongs
    private val trendingSongs = RealSongsData.trendingSongs
    
    /**
     * Get personalized playlist recommendations based on user's listening history
     * @param recentlyPlayed List of recently played songs
     * @param favorites List of favorite songs
     * @return List of recommended playlists
     */
    fun getRecommendedPlaylists(
        recentlyPlayed: List<Music>,
        favorites: List<Music>
    ): List<Playlist> {
        val allPlaylists = LocalDataSource.getAllPlaylists()
        
        // If no history, return trending playlists
        if (recentlyPlayed.isEmpty() && favorites.isEmpty()) {
            return allPlaylists.take(3)
        }
        
        // Analyze user preferences
        val preferredMoods = analyzePreferredMoods(recentlyPlayed + favorites)
        val preferredGenres = analyzePreferredGenres(recentlyPlayed + favorites)
        
        // Score and rank playlists
        val scoredPlaylists = allPlaylists.map { playlist ->
            var score = 0
            
            // Check mood match
            playlist.songs.forEach { song ->
                if (song.mood in preferredMoods) score += 3
                if (song.genre in preferredGenres) score += 2
            }
            
            // Boost AI recommended playlists
            if (playlist.isAIRecommended) score += 5
            
            playlist to score
        }
        
        // Return top 5 recommended playlists
        return scoredPlaylists
            .sortedByDescending { it.second }
            .take(5)
            .map { it.first }
    }
    
    /**
     * Get song recommendations based on a specific song
     * @param song The reference song
     * @return List of similar songs
     */
    fun getSimilarSongs(song: Music): List<Music> {
        val allSongs = LocalDataSource.getAllSongs()
        
        return allSongs
            .filter { it.id != song.id } // Exclude the same song
            .map { candidate ->
                var similarity = 0
                
                // Same artist gets highest priority
                if (candidate.artist.equals(song.artist, ignoreCase = true)) similarity += 5
                
                // Same mood
                if (candidate.mood.equals(song.mood, ignoreCase = true)) similarity += 3
                
                // Same genre
                if (candidate.genre.equals(song.genre, ignoreCase = true)) similarity += 2
                
                // Similar era (within 3 years)
                if (kotlin.math.abs(candidate.releaseYear - song.releaseYear) <= 3) similarity += 1
                
                candidate to similarity
            }
            .filter { it.second > 0 } // Only include songs with some similarity
            .sortedByDescending { it.second }
            .take(10)
            .map { it.first }
    }
    
    /**
     * Get mood-based recommendations
     * @param mood The desired mood
     * @return Playlist of songs matching the mood
     */
    fun getPlaylistByMood(mood: String): Playlist {
        val songs = LocalDataSource.getSongsByMood(mood)
        
        return Playlist(
            id = "ai_mood_$mood",
            name = "$mood Vibes",
            description = "AI curated $mood songs just for you",
            category = mood,
            isAIRecommended = true,
            songs = songs,
            coverImageUrl = "https://via.placeholder.com/400/FF007F/FFFFFF?text=$mood+Vibes"
        )
    }
    
    /**
     * Get time-based recommendations (Morning, Afternoon, Evening, Night)
     * @param hourOfDay The current hour (0-23)
     * @return Recommended playlist for the time
     */
    fun getTimeBasedPlaylist(hourOfDay: Int): Playlist {
        val allSongs = LocalDataSource.getAllSongs()
        
        return when (hourOfDay) {
            in 5..11 -> { // Morning
                Playlist(
                    id = "ai_morning",
                    name = "Fresh Morning",
                    description = "Start your day with uplifting music",
                    category = "Time-based",
                    isAIRecommended = true,
                    songs = allSongs.filter { it.mood in listOf("Happy", "Chill") }.take(8),
                    coverImageUrl = "https://via.placeholder.com/400/007BFF/FFFFFF?text=Morning"
                )
            }
            in 12..16 -> { // Afternoon
                Playlist(
                    id = "ai_afternoon",
                    name = "Afternoon Energy",
                    description = "Keep the momentum going",
                    category = "Time-based",
                    isAIRecommended = true,
                    songs = allSongs.filter { it.mood in listOf("Workout", "Happy") }.take(8),
                    coverImageUrl = "https://via.placeholder.com/400/FF6BB3/FFFFFF?text=Afternoon"
                )
            }
            in 17..21 -> { // Evening
                Playlist(
                    id = "ai_evening",
                    name = "Evening Relaxation",
                    description = "Unwind after a long day",
                    category = "Time-based",
                    isAIRecommended = true,
                    songs = allSongs.filter { it.mood in listOf("Love", "Chill") }.take(8),
                    coverImageUrl = "https://via.placeholder.com/400/4DA6FF/FFFFFF?text=Evening"
                )
            }
            else -> { // Night
                Playlist(
                    id = "ai_night",
                    name = "Night Melodies",
                    description = "Peaceful songs for the night",
                    category = "Time-based",
                    isAIRecommended = true,
                    songs = allSongs.filter { it.mood in listOf("Sad", "Chill", "Love") }.take(8),
                    coverImageUrl = "https://via.placeholder.com/400/CC0066/FFFFFF?text=Night"
                )
            }
        }
    }
    
    /**
     * Analyze and extract preferred moods from listening history
     */
    private fun analyzePreferredMoods(songs: List<Music>): Set<String> {
        val moodFrequency = songs
            .groupingBy { it.mood }
            .eachCount()
            .entries
            .sortedByDescending { it.value }
            .take(3)
            .map { it.key }
        
        return moodFrequency.toSet()
    }
    
    /**
     * Analyze and extract preferred genres from listening history
     */
    private fun analyzePreferredGenres(songs: List<Music>): Set<String> {
        val genreFrequency = songs
            .groupingBy { it.genre }
            .eachCount()
            .entries
            .sortedByDescending { it.value }
            .take(3)
            .map { it.key }
        
        return genreFrequency.toSet()
    }
    
    /**
     * Get trending songs based on play count
     */
    fun getTrendingSongs(): List<Music> {
        return trendingSongs
    }
    
    /**
     * Get discovery playlist with lesser-known songs
     */
    fun getDiscoveryPlaylist(): Playlist {
        val songs = LocalDataSource.getAllSongs()
            .sortedBy { it.playCount }
            .take(10)
        
        return Playlist(
            id = "ai_discover",
            name = "Discover New Music",
            description = "Hidden gems you might love",
            category = "Discovery",
            isAIRecommended = true,
            songs = songs,
            coverImageUrl = "https://via.placeholder.com/400/0056B3/FFFFFF?text=Discover"
        )
    }
}
