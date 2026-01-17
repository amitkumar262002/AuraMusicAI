package com.example.auramusicai.data.models

/**
 * Podcast data model
 */
data class Podcast(
    val id: String,
    val title: String,
    val host: String,
    val description: String,
    val episodeCount: Int,
    val coverImageUrl: String = "",
    val category: String = "General",
    val rating: Float = 4.5f,
    val language: String = "English"
)

/**
 * Podcast Episode data model
 */
data class PodcastEpisode(
    val id: String,
    val podcastId: String,
    val episodeNumber: Int,
    val title: String,
    val description: String,
    val duration: Int, // in seconds
    val releaseDate: String,
    val coverImageUrl: String = "",
    val audioUrl: String = ""
)
