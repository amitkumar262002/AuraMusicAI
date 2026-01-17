package com.example.auramusicai.data.models

/**
 * Data class representing a music track
 */
data class Music(
    val id: String,
    val title: String,
    val artist: String,
    val album: String,
    val duration: Int, // Duration in seconds
    val coverImageUrl: String = "",
    val audioUrl: String = "https://prod-1.storage.jamendo.com/?trackid=1838534&format=mp32",
    val genre: String = "",
    val mood: String = "", // Happy, Sad, Love, Chill, Workout
    val language: String = "Hindi",
    val playCount: Int = 0,
    val releaseYear: Int = 2024
) {
    /**
     * Returns formatted duration string (MM:SS)
     */
    fun getFormattedDuration(): String {
        val minutes = duration / 60
        val seconds = duration % 60
        return String.format("%02d:%02d", minutes, seconds)
    }
}
