package com.example.auramusicai.data

import com.example.auramusicai.data.models.Podcast
import com.example.auramusicai.data.models.PodcastEpisode

/**
 * Podcasts Database
 * Popular Indian podcasts and episodes
 */
object PodcastsData {
    
    val allPodcasts = listOf(
        Podcast(
            id = "p1",
            title = "The Ranveer Show",
            host = "Ranveer Allahbadia (BeerBiceps)",
            description = "Deep conversations with successful people",
            episodeCount = 250,
            coverImageUrl = "ranveer_show",
            category = "Talk Show",
            rating = 4.8f,
            language = "Hindi/English"
        ),
        Podcast(
            id = "p2",
            title = "Chalte Chalte",
            host = "Neelesh Misra",
            description = "Stories from real life, beautifully narrated",
            episodeCount = 180,
            coverImageUrl = "chalte_chalte",
            category = "Stories",
            rating = 4.9f,
            language = "Hindi"
        ),
        Podcast(
            id = "p3",
            title = "Maha Bharat with Dhruv Rathee",
            host = "Dhruv Rathee",
            description = "Deep dive into Indian history and mythology",
            episodeCount = 50,
            coverImageUrl = "maha_bharat",
            category = "History",
            rating = 4.7f,
            language = "Hindi"
        ),
        Podcast(
            id = "p4",
            title = "Simplified",
            host = "Chuck & Josh",
            description = "Comedy podcast explaining everyday things",
            episodeCount = 120,
            coverImageUrl = "simplified",
            category = "Comedy",
            rating = 4.6f,
            language = "English"
        ),
        Podcast(
            id = "p5",
            title = "Infinights",
            host = "Anushka Sharma",
            description = "Four brave adventurers journey to join the Infinights",
            episodeCount = 27,
            coverImageUrl = "infinights",
            category = "Fiction",
            rating = 4.5f,
            language = "English"
        ),
        Podcast(
            id = "p6",
            title = "Gopi Sudhakar Ennenna Solranga",
            host = "Gopi Sudhakar",
            description = "Tamil comedy podcast with hilarious takes",
            episodeCount = 85,
            coverImageUrl = "gopi_sudhakar",
            category = "Comedy",
            rating = 4.7f,
            language = "Tamil"
        ),
        Podcast(
            id = "p7",
            title = "Oh Shinchan!",
            host = "Try me, Beyonce!",
            description = "Comedy podcast with funny episodes",
            episodeCount = 45,
            coverImageUrl = "oh_shinchan",
            category = "Comedy",
            rating = 4.4f,
            language = "English"
        ),
        Podcast(
            id = "p8",
            title = "Dostcast",
            host = "Varun & Tanmay",
            description = "Two friends talking about everything",
            episodeCount = 95,
            coverImageUrl = "dostcast",
            category = "Talk Show",
            rating = 4.5f,
            language = "Hindi/English"
        ),
        Podcast(
            id = "p9",
            title = "Cyrus Says",
            host = "Cyrus Broacha",
            description = "Award-winning weekly podcast",
            episodeCount = 200,
            coverImageUrl = "cyrus_says",
            category = "Talk Show",
            rating = 4.6f,
            language = "English"
        ),
        Podcast(
            id = "p10",
            title = "Stories by Sudhir Mishra",
            host = "Sudhir Mishra",
            description = "Filmmaker shares captivating stories",
            episodeCount = 60,
            coverImageUrl = "sudhir_mishra",
            category = "Stories",
            rating = 4.8f,
            language = "Hindi"
        )
    )
    
    val podcastEpisodes = listOf(
        // The Ranveer Show Episodes
        PodcastEpisode(
            id = "ep1",
            podcastId = "p1",
            episodeNumber = 1,
            title = "Virat Kohli Special",
            description = "In-depth conversation with Indian cricket captain",
            duration = 3600,
            releaseDate = "May 2023",
            coverImageUrl = "ranveer_virat"
        ),
        PodcastEpisode(
            id = "ep2",
            podcastId = "p1",
            episodeNumber = 2,
            title = "Sadhguru on Spirituality",
            description = "Exploring consciousness and inner engineering",
            duration = 4200,
            releaseDate = "June 2023",
            coverImageUrl = "ranveer_sadhguru"
        ),
        
        // Chalte Chalte Episodes
        PodcastEpisode(
            id = "ep3",
            podcastId = "p2",
            episodeNumber = 1,
            title = "Ek Purana Ghar",
            description = "A touching story about an old house and memories",
            duration = 1800,
            releaseDate = "March 2023",
            coverImageUrl = "chalte_chalte_1"
        ),
        
        // Infinights Episodes
        PodcastEpisode(
            id = "ep4",
            podcastId = "p5",
            episodeNumber = 27,
            title = "Episode 27 - Summer Holidays! 🤪 😂",
            description = "Gopi Sudhakar Ennenna Solranga (Tamil Comedy)",
            duration = 2340,
            releaseDate = "May 2021",
            coverImageUrl = "infinights_27"
        ),
        PodcastEpisode(
            id = "ep5",
            podcastId = "p5",
            episodeNumber = 1,
            title = "Preview episode",
            description = "Four brave adventurers begin a journey to Boulderay to join the Infinights. Join the Party on Patreon.com/StinkyDragon!",
            duration = 2360,
            releaseDate = "May 2021",
            coverImageUrl = "infinights_preview"
        ),
        
        // Oh Shinchan Episodes
        PodcastEpisode(
            id = "ep6",
            podcastId = "p7",
            episodeNumber = 1,
            title = "Oh shinchan!",
            description = "Episode - Try me, Beyonce!",
            duration = 1800,
            releaseDate = "April 2023",
            coverImageUrl = "oh_shinchan_1"
        ),
        
        // Dostcast Episodes
        PodcastEpisode(
            id = "ep7",
            podcastId = "p8",
            episodeNumber = 42,
            title = "Friendship Goals",
            description = "Talking about what makes friendships last",
            duration = 2700,
            releaseDate = "July 2023",
            coverImageUrl = "dostcast_42"
        ),
        
        // Cyrus Says Episodes
        PodcastEpisode(
            id = "ep8",
            podcastId = "p9",
            episodeNumber = 150,
            title = "Special 150th Episode",
            description = "Celebrating 150 episodes with special guests",
            duration = 3300,
            releaseDate = "August 2023",
            coverImageUrl = "cyrus_150"
        ),
        
        // Maha Bharat Episodes
        PodcastEpisode(
            id = "ep9",
            podcastId = "p3",
            episodeNumber = 10,
            title = "Battle of Kurukshetra",
            description = "The epic battle explained in detail",
            duration = 3900,
            releaseDate = "September 2023",
            coverImageUrl = "maha_bharat_10"
        ),
        
        // Stories by Sudhir Mishra
        PodcastEpisode(
            id = "ep10",
            podcastId = "p10",
            episodeNumber = 25,
            title = "Mumbai Diaries",
            description = "Stories from the city of dreams",
            duration = 2100,
            releaseDate = "October 2023",
            coverImageUrl = "sudhir_25"
        )
    )
}
