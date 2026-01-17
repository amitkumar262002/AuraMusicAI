package com.example.auramusicai.data

import com.example.auramusicai.data.models.Music
import com.example.auramusicai.data.models.Playlist

/**
 * Local data source for music and playlists
 * Using real Indian songs database
 */
object LocalDataSource {
    
    // Using real Indian songs database
    private val allSongs = RealSongsData.allSongs
    private val allPlaylists = RealSongsData.allPlaylists
    
    // Keep some for backward compatibility
    private val hindiSongs = listOf(
        Music(
            id = "1", title = "Tum Hi Ho", artist = "Arijit Singh",
            album = "Aashiqui 2", duration = 262, genre = "Romantic", mood = "Love",
            coverImageUrl = "https://via.placeholder.com/300/FF007F/FFFFFF?text=Tum+Hi+Ho",
            releaseYear = 2013, playCount = 15000
        ),
        Music(
            id = "2", title = "Channa Mereya", artist = "Arijit Singh",
            album = "Ae Dil Hai Mushkil", duration = 298, genre = "Sad", mood = "Sad",
            coverImageUrl = "https://via.placeholder.com/300/007BFF/FFFFFF?text=Channa+Mereya",
            releaseYear = 2016, playCount = 12000
        ),
        Music(
            id = "3", title = "Apna Time Aayega", artist = "Ranveer Singh",
            album = "Gully Boy", duration = 176, genre = "Hip-Hop", mood = "Workout",
            coverImageUrl = "https://via.placeholder.com/300/FF6BB3/FFFFFF?text=Apna+Time",
            releaseYear = 2019, playCount = 20000
        ),
        Music(
            id = "4", title = "Kalank Title Track", artist = "Arijit Singh",
            album = "Kalank", duration = 285, genre = "Romantic", mood = "Love",
            coverImageUrl = "https://via.placeholder.com/300/4DA6FF/FFFFFF?text=Kalank",
            releaseYear = 2019, playCount = 9000
        ),
        Music(
            id = "5", title = "Raabta", artist = "Arijit Singh",
            album = "Agent Vinod", duration = 241, genre = "Romantic", mood = "Love",
            coverImageUrl = "https://via.placeholder.com/300/CC0066/FFFFFF?text=Raabta",
            releaseYear = 2012, playCount = 11000
        ),
        Music(
            id = "6", title = "Kal Ho Naa Ho", artist = "Sonu Nigam",
            album = "Kal Ho Naa Ho", duration = 327, genre = "Sad", mood = "Sad",
            coverImageUrl = "https://via.placeholder.com/300/0056B3/FFFFFF?text=KHNH",
            releaseYear = 2003, playCount = 18000
        ),
        Music(
            id = "7", title = "Kaun Tujhe", artist = "Palak Muchhal",
            album = "M.S. Dhoni", duration = 279, genre = "Romantic", mood = "Love",
            coverImageUrl = "https://via.placeholder.com/300/FF007F/FFFFFF?text=Kaun+Tujhe",
            releaseYear = 2016, playCount = 8500
        ),
        Music(
            id = "8", title = "Balam Pichkari", artist = "Shalmali Kholgade",
            album = "Yeh Jawaani Hai Deewani", duration = 234, genre = "Dance", mood = "Happy",
            coverImageUrl = "https://via.placeholder.com/300/007BFF/FFFFFF?text=Balam",
            releaseYear = 2013, playCount = 14000
        ),
        Music(
            id = "9", title = "Zara Sa", artist = "KK",
            album = "Jannat", duration = 258, genre = "Romantic", mood = "Love",
            coverImageUrl = "https://via.placeholder.com/300/FF6BB3/FFFFFF?text=Zara+Sa",
            releaseYear = 2008, playCount = 10000
        ),
        Music(
            id = "10", title = "Kesariya", artist = "Arijit Singh",
            album = "Brahmastra", duration = 268, genre = "Romantic", mood = "Love",
            coverImageUrl = "https://via.placeholder.com/300/4DA6FF/FFFFFF?text=Kesariya",
            releaseYear = 2022, playCount = 25000
        ),
        Music(
            id = "11", title = "Jhoome Jo Pathaan", artist = "Arijit Singh",
            album = "Pathaan", duration = 199, genre = "Dance", mood = "Happy",
            coverImageUrl = "https://via.placeholder.com/300/CC0066/FFFFFF?text=Pathaan",
            releaseYear = 2023, playCount = 22000
        ),
        Music(
            id = "12", title = "Deva Deva", artist = "Arijit Singh",
            album = "Brahmastra", duration = 243, genre = "Devotional", mood = "Chill",
            coverImageUrl = "https://via.placeholder.com/300/0056B3/FFFFFF?text=Deva+Deva",
            releaseYear = 2022, playCount = 19000
        ),
        Music(
            id = "13", title = "Tum Se Hi", artist = "Mohit Chauhan",
            album = "Jab We Met", duration = 323, genre = "Romantic", mood = "Love",
            coverImageUrl = "https://via.placeholder.com/300/FF007F/FFFFFF?text=Tum+Se+Hi",
            releaseYear = 2007, playCount = 16000
        ),
        Music(
            id = "14", title = "Satrangi Re", artist = "Arijit Singh",
            album = "Dil Bechara", duration = 256, genre = "Romantic", mood = "Love",
            coverImageUrl = "https://via.placeholder.com/300/007BFF/FFFFFF?text=Satrangi",
            releaseYear = 2020, playCount = 13000
        ),
        Music(
            id = "15", title = "Badtameez Dil", artist = "Benny Dayal",
            album = "Yeh Jawaani Hai Deewani", duration = 208, genre = "Dance", mood = "Happy",
            coverImageUrl = "https://via.placeholder.com/300/FF6BB3/FFFFFF?text=Badtameez",
            releaseYear = 2013, playCount = 17000
        ),
        Music(
            id = "16", title = "Hawayein", artist = "Arijit Singh",
            album = "Jab Harry Met Sejal", duration = 228, genre = "Romantic", mood = "Love",
            coverImageUrl = "https://via.placeholder.com/300/4DA6FF/FFFFFF?text=Hawayein",
            releaseYear = 2017, playCount = 14500
        ),
        Music(
            id = "17", title = "Janam Janam", artist = "Arijit Singh",
            album = "Dilwale", duration = 218, genre = "Romantic", mood = "Love",
            coverImageUrl = "https://via.placeholder.com/300/CC0066/FFFFFF?text=Janam+Janam",
            releaseYear = 2015, playCount = 15500
        ),
        Music(
            id = "18", title = "Shayad", artist = "Arijit Singh",
            album = "Love Aaj Kal", duration = 237, genre = "Romantic", mood = "Sad",
            coverImageUrl = "https://via.placeholder.com/300/0056B3/FFFFFF?text=Shayad",
            releaseYear = 2020, playCount = 11500
        ),
        Music(
            id = "19", title = "Ghungroo", artist = "Arijit Singh",
            album = "War", duration = 302, genre = "Dance", mood = "Happy",
            coverImageUrl = "https://via.placeholder.com/300/FF007F/FFFFFF?text=Ghungroo",
            releaseYear = 2019, playCount = 21000
        ),
        Music(
            id = "20", title = "Ae Watan", artist = "Arijit Singh",
            album = "Raazi", duration = 191, genre = "Patriotic", mood = "Chill",
            coverImageUrl = "https://via.placeholder.com/300/007BFF/FFFFFF?text=Ae+Watan",
            releaseYear = 2018, playCount = 12500
        )
    )
    
    // Predefined playlists based on Chosic Hindi playlist ideas
    private val predefinedPlaylists = listOf(
        Playlist(
            id = "p1",
            name = "Bollywood Beats",
            description = "The ultimate Bollywood dance party hits!",
            category = "Dance",
            coverImageUrl = "https://via.placeholder.com/400/FF007F/FFFFFF?text=Bollywood+Beats",
            songs = listOf(
                hindiSongs[7], hindiSongs[10], hindiSongs[14], hindiSongs[18], hindiSongs[2]
            )
        ),
        Playlist(
            id = "p2",
            name = "Heart Touching Hindi Songs",
            description = "Romantic melodies that touch your soul",
            category = "Romantic",
            coverImageUrl = "https://via.placeholder.com/400/007BFF/FFFFFF?text=Heart+Touching",
            songs = listOf(
                hindiSongs[0], hindiSongs[4], hindiSongs[6], hindiSongs[8], hindiSongs[12], hindiSongs[16]
            )
        ),
        Playlist(
            id = "p3",
            name = "LoFi Hindi Vibes",
            description = "Chill and relaxing Hindi music",
            category = "Chill",
            coverImageUrl = "https://via.placeholder.com/400/FF6BB3/FFFFFF?text=LoFi+Hindi",
            songs = listOf(
                hindiSongs[11], hindiSongs[19], hindiSongs[13], hindiSongs[3]
            )
        ),
        Playlist(
            id = "p4",
            name = "Sad Songs Collection",
            description = "When you need to feel the emotions",
            category = "Sad",
            coverImageUrl = "https://via.placeholder.com/400/4DA6FF/FFFFFF?text=Sad+Songs",
            songs = listOf(
                hindiSongs[1], hindiSongs[5], hindiSongs[17]
            )
        ),
        Playlist(
            id = "p5",
            name = "Workout Motivation",
            description = "Pump up your workout with these energetic tracks",
            category = "Workout",
            coverImageUrl = "https://via.placeholder.com/400/CC0066/FFFFFF?text=Workout",
            songs = listOf(
                hindiSongs[2], hindiSongs[10], hindiSongs[7]
            )
        ),
        Playlist(
            id = "p6",
            name = "Arijit Singh Special",
            description = "Best of Arijit Singh's magical voice",
            category = "Artist Special",
            coverImageUrl = "https://via.placeholder.com/400/0056B3/FFFFFF?text=Arijit+Singh",
            songs = hindiSongs.filter { it.artist.contains("Arijit") }
        ),
        Playlist(
            id = "p7",
            name = "90s-2000s Nostalgia",
            description = "Take a trip down memory lane",
            category = "Retro",
            coverImageUrl = "https://via.placeholder.com/400/FF007F/FFFFFF?text=Nostalgia",
            songs = listOf(
                hindiSongs[5], hindiSongs[8], hindiSongs[12]
            )
        ),
        Playlist(
            id = "p8",
            name = "Latest Hindi Hits",
            description = "Fresh and trending Hindi songs",
            category = "Trending",
            coverImageUrl = "https://via.placeholder.com/400/007BFF/FFFFFF?text=Latest+Hits",
            songs = listOf(
                hindiSongs[9], hindiSongs[10], hindiSongs[11], hindiSongs[13]
            )
        )
    )
    
    /**
     * Get all available songs
     */
    fun getAllSongs(): List<Music> = allSongs
    
    /**
     * Get all playlists
     */
    fun getAllPlaylists(): List<Playlist> = allPlaylists
    
    /**
     * Get song by ID
     */
    fun getSongById(id: String): Music? = allSongs.find { it.id == id }
    
    /**
     * Get playlist by ID
     */
    fun getPlaylistById(id: String): Playlist? = allPlaylists.find { it.id == id }
    
    /**
     * Get songs by mood
     */
    fun getSongsByMood(mood: String): List<Music> {
        return allSongs.filter { it.mood.equals(mood, ignoreCase = true) }
    }
    
    /**
     * Get songs by genre
     */
    fun getSongsByGenre(genre: String): List<Music> {
        return allSongs.filter { it.genre.equals(genre, ignoreCase = true) }
    }
    
    /**
     * Search songs by query
     */
    fun searchSongs(query: String): List<Music> {
        val lowerQuery = query.lowercase()
        return allSongs.filter {
            it.title.lowercase().contains(lowerQuery) ||
            it.artist.lowercase().contains(lowerQuery)
        }
    }
    
    /**
     * Get playlists by category
     */
    fun getPlaylistsByCategory(category: String): List<Playlist> {
        return allPlaylists.filter { it.category.equals(category, ignoreCase = true) }
    }
}