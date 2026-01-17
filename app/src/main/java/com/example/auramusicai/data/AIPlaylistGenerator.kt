package com.example.auramusicai.data

import com.example.auramusicai.data.models.Music
import com.example.auramusicai.data.models.Playlist
import kotlin.random.Random

/**
 * AI-powered playlist generator based on user preferences
 * Generates custom playlists based on mood, genre, and artist selection
 */
object AIPlaylistGenerator {
    
    /**
     * Generate playlist based on user preferences
     * @param mood User selected mood (Happy, Sad, Chill, Love, Focus, Energetic)
     * @param genre User selected genre (Bollywood, Pop, LoFi, Classical, EDM, Rock)
     * @param artistName Optional artist name filter
     * @return Generated playlist with matching songs
     */
    fun generatePlaylist(
        mood: String?,
        genre: String?,
        artistName: String? = null
    ): Playlist {
        val allSongs = LocalDataSource.getAllSongs()
        
        // Filter songs based on criteria
        var filteredSongs = allSongs
        
        // Filter by mood
        if (!mood.isNullOrBlank() && mood != "Any") {
            filteredSongs = filteredSongs.filter { 
                it.mood.equals(mood, ignoreCase = true) 
            }
        }
        
        // Filter by genre
        if (!genre.isNullOrBlank() && genre != "Any") {
            filteredSongs = filteredSongs.filter { 
                it.genre.equals(genre, ignoreCase = true) ||
                it.genre.contains(genre, ignoreCase = true)
            }
        }
        
        // Filter by artist
        if (!artistName.isNullOrBlank()) {
            filteredSongs = filteredSongs.filter { 
                it.artist.contains(artistName, ignoreCase = true) 
            }
        }
        
        // If no songs match, return popular songs
        if (filteredSongs.isEmpty()) {
            filteredSongs = allSongs.sortedByDescending { it.playCount }.take(10)
        }
        
        // Shuffle and take up to 15 songs
        val selectedSongs = filteredSongs.shuffled().take(15)
        
        // Generate playlist name and description
        val playlistName = generatePlaylistName(mood, genre, artistName)
        val description = generatePlaylistDescription(mood, genre, artistName, selectedSongs.size)
        
        return Playlist(
            id = "generated_${System.currentTimeMillis()}",
            name = playlistName,
            description = description,
            songs = selectedSongs,
            category = genre ?: "Mixed",
            isAIRecommended = true,
            coverImageUrl = generateCoverUrl(mood, genre)
        )
    }
    
    /**
     * Generate multiple playlist variations
     */
    fun generateMultiplePlaylists(
        mood: String?,
        genre: String?,
        artistName: String? = null,
        count: Int = 3
    ): List<Playlist> {
        val playlists = mutableListOf<Playlist>()
        
        // Generate primary playlist
        playlists.add(generatePlaylist(mood, genre, artistName))
        
        // Generate variations
        for (i in 1 until count) {
            val variation = generatePlaylistVariation(mood, genre, artistName)
            playlists.add(variation)
        }
        
        return playlists
    }
    
    /**
     * Generate playlist variation with slightly different criteria
     */
    private fun generatePlaylistVariation(
        mood: String?,
        genre: String?,
        artistName: String?
    ): Playlist {
        val allSongs = LocalDataSource.getAllSongs()
        
        // Mix primary criteria with random exploration
        val songs = when (Random.nextInt(3)) {
            0 -> {
                // Similar mood, different genre
                allSongs.filter { it.mood.equals(mood, ignoreCase = true) }
                    .shuffled()
                    .take(12)
            }
            1 -> {
                // Similar genre, different mood
                allSongs.filter { 
                    it.genre.contains(genre ?: "", ignoreCase = true) 
                }
                .shuffled()
                .take(12)
            }
            else -> {
                // Trending songs
                allSongs.sortedByDescending { it.playCount }
                    .shuffled()
                    .take(12)
            }
        }
        
        val finalSongs = if (songs.isEmpty()) {
            allSongs.shuffled().take(10)
        } else {
            songs
        }
        
        val variantName = generateVariationName(mood, genre)
        val description = "A fresh take on your preferences with ${finalSongs.size} handpicked tracks"
        
        return Playlist(
            id = "variant_${System.currentTimeMillis()}_${Random.nextInt(1000)}",
            name = variantName,
            description = description,
            songs = finalSongs,
            category = genre ?: "Mixed",
            isAIRecommended = true,
            coverImageUrl = generateCoverUrl(mood, genre)
        )
    }
    
    /**
     * Generate smart playlist name based on criteria
     */
    private fun generatePlaylistName(mood: String?, genre: String?, artistName: String?): String {
        return when {
            !artistName.isNullOrBlank() -> {
                "$artistName ${mood ?: "Mix"} Collection"
            }
            !mood.isNullOrBlank() && !genre.isNullOrBlank() -> {
                "$mood $genre Vibes"
            }
            !mood.isNullOrBlank() -> {
                "$mood Mood Mix"
            }
            !genre.isNullOrBlank() -> {
                "$genre Essentials"
            }
            else -> {
                "Your AI Mix ${Random.nextInt(1, 100)}"
            }
        }
    }
    
    /**
     * Generate variation playlist name
     */
    private fun generateVariationName(mood: String?, genre: String?): String {
        val prefixes = listOf("Alternative", "Discover", "Hidden", "Fresh", "New")
        val suffixes = listOf("Mix", "Collection", "Vibes", "Playlist", "Selection")
        
        val prefix = prefixes.random()
        val suffix = suffixes.random()
        
        return when {
            !mood.isNullOrBlank() -> "$prefix $mood $suffix"
            !genre.isNullOrBlank() -> "$prefix $genre $suffix"
            else -> "$prefix $suffix"
        }
    }
    
    /**
     * Generate playlist description
     */
    private fun generatePlaylistDescription(
        mood: String?,
        genre: String?,
        artistName: String?,
        songCount: Int
    ): String {
        return when {
            !artistName.isNullOrBlank() -> {
                "AI-curated playlist featuring $artistName with $songCount amazing tracks"
            }
            !mood.isNullOrBlank() && !genre.isNullOrBlank() -> {
                "Perfect $genre songs for when you're feeling $mood. $songCount tracks curated by AI"
            }
            !mood.isNullOrBlank() -> {
                "AI-generated $mood mood playlist with $songCount handpicked songs"
            }
            !genre.isNullOrBlank() -> {
                "The best of $genre music. $songCount tracks you'll love"
            }
            else -> {
                "Personalized mix of $songCount songs created just for you by AI"
            }
        }
    }
    
    /**
     * Generate cover image URL based on preferences
     */
    private fun generateCoverUrl(mood: String?, genre: String?): String {
        val color1 = when (mood?.lowercase()) {
            "happy", "energetic" -> "FFD700"
            "sad" -> "4169E1"
            "love" -> "FF007F"
            "chill", "focus" -> "87CEEB"
            else -> "FF007F"
        }
        
        val color2 = when (genre?.lowercase()) {
            "pop", "bollywood" -> "FF1493"
            "lofi", "classical" -> "9370DB"
            "edm", "rock" -> "00CED1"
            else -> "007BFF"
        }
        
        return "https://via.placeholder.com/400/$color1/$color2?text=${mood ?: "AI"}+${genre ?: "Mix"}"
    }
    
    /**
     * Get mood suggestions for user
     */
    fun getMoodSuggestions(): List<String> {
        return listOf("Happy", "Sad", "Chill", "Love", "Focus", "Energetic", "Any")
    }
    
    /**
     * Get genre suggestions for user
     */
    fun getGenreSuggestions(): List<String> {
        return listOf("Bollywood", "Pop", "LoFi", "Classical", "EDM", "Rock", "Romantic", "Hip-Hop", "Any")
    }
    
    /**
     * Get trending moods based on time of day
     */
    fun getTrendingMood(): String {
        val hour = java.util.Calendar.getInstance().get(java.util.Calendar.HOUR_OF_DAY)
        return when (hour) {
            in 5..11 -> "Energetic"
            in 12..16 -> "Focus"
            in 17..21 -> "Chill"
            else -> "Love"
        }
    }
    
    /**
     * Get quick suggestions for user
     */
    fun getQuickSuggestions(): List<Pair<String, String>> {
        return listOf(
            "Happy" to "Bollywood",
            "Chill" to "LoFi",
            "Love" to "Romantic",
            "Focus" to "Classical",
            "Energetic" to "Pop",
            "Sad" to "Romantic"
        )
    }
}
