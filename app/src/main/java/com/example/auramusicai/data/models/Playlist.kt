package com.example.auramusicai.data.models

/**
 * Data class representing a music playlist
 */
data class Playlist(
    val id: String,
    val name: String,
    val description: String,
    val coverImageUrl: String = "",
    val songs: List<Music> = emptyList(),
    val category: String = "", // Bollywood, Romantic, Workout, etc.
    val isAIRecommended: Boolean = false,
    val createdDate: Long = System.currentTimeMillis()
) {
    /**
     * Returns total duration of all songs in playlist
     */
    fun getTotalDuration(): Int {
        return songs.sumOf { it.duration }
    }
    
    /**
     * Returns formatted total duration string (HH:MM:SS or MM:SS)
     */
    fun getFormattedTotalDuration(): String {
        val totalSeconds = getTotalDuration()
        val hours = totalSeconds / 3600
        val minutes = (totalSeconds % 3600) / 60
        val seconds = totalSeconds % 60
        
        return if (hours > 0) {
            String.format("%02d:%02d:%02d", hours, minutes, seconds)
        } else {
            String.format("%02d:%02d", minutes, seconds)
        }
    }
    
    /**
     * Returns the number of songs in the playlist
     */
    fun getSongCount(): Int = songs.size
}
