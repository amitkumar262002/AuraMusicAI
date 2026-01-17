package com.example.auramusicai.data

import com.example.auramusicai.data.models.Music

/**
 * Large Songs Database - 1000+ Songs
 * Generated with popular Indian songs across languages
 */
object LargeSongsDatabase {
    
    fun generateLargeSongDatabase(): List<Music> {
        val songs = mutableListOf<Music>()
        
        // Add existing 40 real songs
        songs.addAll(RealSongsData.allSongs)
        
        // Generate 960 more songs to reach 1000+
        songs.addAll(generateBollywoodSongs(200))
        songs.addAll(generatePunjabiSongs(200))
        songs.addAll(generateHaryanviSongs(150))
        songs.addAll(generateBhojpuriSongs(150))
        songs.addAll(generateTamilSongs(100))
        songs.addAll(generateTeluguSongs(100))
        songs.addAll(generateMalayalamSongs(60))
        
        return songs
    }
    
    private fun generateBollywoodSongs(count: Int): List<Music> {
        val titles = listOf(
            "Tum Hi Ho", "Channa Mereya", "Kabira", "Gerua", "Dilwale",
            "Pal", "Tujhe Kitna Chahne Lage", "Bekhayali", "Teri Mitti",
            "Ve Maahi", "Kalank", "First Class", "Dil Diyan Gallan",
            "Ik Vaari Aa", "Ae Dil Hai Mushkil", "Phir Bhi Tumko Chaahunga",
            "Humsafar", "Tera Ban Jaunga", "Sooraj Dooba Hain", "Nashe Si Chadh Gayi",
            "Gulabi Aankhen", "Mere Sapno Ki Rani", "Tum Se Hi", "Tere Naam",
            "Sajan Ji Ghar Aaye", "Pehla Nasha", "Chaiyya Chaiyya", "Kuch Kuch Hota Hai",
            "Tujhe Dekha To", "Suraj Hua Maddham", "Mohabbatein", "Vande Mataram",
            "Maa Tujhe Salaam", "Jai Ho", "Radha", "Manma Emotion", "Kar Har Maidaan Fateh"
        )
        
        val artists = listOf(
            "Arijit Singh", "Shreya Ghoshal", "Sonu Nigam", "Neha Kakkar",
            "Atif Aslam", "Armaan Malik", "Vishal Mishra", "Jubin Nautiyal",
            "Darshan Raval", "Yo Yo Honey Singh", "Badshah", "KK",
            "Shaan", "Sunidhi Chauhan", "Alka Yagnik", "Kumar Sanu"
        )
        
        return (1..count).map { index ->
            Music(
                id = "bollywood_$index",
                title = "${titles[index % titles.size]} ${if (index > titles.size) "($index)" else ""}",
                artist = artists[index % artists.size],
                album = "Bollywood Hits Vol ${index / 10 + 1}",
                duration = 180 + (index % 120),
                genre = "Bollywood",
                mood = listOf("Romantic", "Party", "Sad", "Happy", "Energetic")[index % 5],
                coverImageUrl = "bollywood_${index % 10}",
                language = "Hindi",
                releaseYear = 2015 + (index % 10),
                playCount = 5000 + (index * 50)
            )
        }
    }
    
    private fun generatePunjabiSongs(count: Int): List<Music> {
        val titles = listOf(
            "Excuses", "Brown Munde", "Baller", "Cheques", "Daku",
            "Elevated", "No Cap", "One Love", "Desires", "With You",
            "Kya Baat Aa", "Naah", "High Rated Gabru", "Suit Suit",
            "Lahore", "Patiala Peg", "3 Peg", "Qismat", "Backbone",
            "So High", "Same Beef", "Jatt Da Muqabala", "Brown Rang",
            "Kar Gayi Chull", "Illegal Weapon", "Lamborghini", "Buzz"
        )
        
        val artists = listOf(
            "AP Dhillon", "Shubh", "Diljit Dosanjh", "Harrdy Sandhu",
            "Guru Randhawa", "Sidhu Moose Wala", "Karan Aujla", "Ammy Virk",
            "Parmish Verma", "Jassi Gill", "Badshah", "Garry Sandhu"
        )
        
        return (1..count).map { index ->
            Music(
                id = "punjabi_$index",
                title = "${titles[index % titles.size]} ${if (index > titles.size) "Remix" else ""}",
                artist = artists[index % artists.size],
                album = "Punjabi Hits ${index / 10 + 1}",
                duration = 160 + (index % 100),
                genre = "Punjabi Pop",
                mood = listOf("Party", "Energetic", "Romantic", "Chill")[index % 4],
                coverImageUrl = "punjabi_${index % 10}",
                language = "Punjabi",
                releaseYear = 2018 + (index % 7),
                playCount = 8000 + (index * 100)
            )
        }
    }
    
    private fun generateHaryanviSongs(count: Int): List<Music> {
        val titles = listOf(
            "52 Gaj Ka Daman", "Bahu Kale Ki", "Badli Badli Laage",
            "Goli Chal Javegi", "Solid Body", "Teri Aakhya Ka Yo Kajal",
            "Jaat Ka Chora", "Jhanjhar", "Kasoote", "Tere Jaisa Yaar Kahan"
        )
        
        val artists = listOf(
            "Sapna Choudhary", "Renuka Panwar", "Raju Punjabi",
            "Masoom Sharma", "Ajay Hooda", "Vickky Kajla"
        )
        
        return (1..count).map { index ->
            Music(
                id = "haryanvi_$index",
                title = "${titles[index % titles.size]} Part ${index / titles.size + 1}",
                artist = artists[index % artists.size],
                album = "Haryanvi Collection ${index / 10 + 1}",
                duration = 190 + (index % 110),
                genre = "Haryanvi Folk",
                mood = listOf("Party", "Energetic", "Romantic")[index % 3],
                coverImageUrl = "haryanvi_${index % 8}",
                language = "Haryanvi",
                releaseYear = 2019 + (index % 6),
                playCount = 6000 + (index * 80)
            )
        }
    }
    
    private fun generateBhojpuriSongs(count: Int): List<Music> {
        val titles = listOf(
            "Lollipop Lagelu", "Kamariya Kare Lapa Lap", "Nirahua Satal Rahe",
            "Tempu Se Aayi", "Zila Top Lagelu", "Patna Se Pakistan",
            "Dulhin Ganga Paar Ke", "Lehanga Lal Ho Jayee", "Raja Ji"
        )
        
        val artists = listOf(
            "Pawan Singh", "Khesari Lal Yadav", "Dinesh Lal Nirahua",
            "Ritesh Pandey", "Arvind Akela Kallu"
        )
        
        return (1..count).map { index ->
            Music(
                id = "bhojpuri_$index",
                title = "${titles[index % titles.size]} ${index / titles.size + 1}",
                artist = artists[index % artists.size],
                album = "Bhojpuri Dhamaka ${index / 10 + 1}",
                duration = 195 + (index % 105),
                genre = "Bhojpuri Folk",
                mood = listOf("Party", "Energetic", "Romantic")[index % 3],
                coverImageUrl = "bhojpuri_${index % 7}",
                language = "Bhojpuri",
                releaseYear = 2017 + (index % 8),
                playCount = 7000 + (index * 90)
            )
        }
    }
    
    private fun generateTamilSongs(count: Int): List<Music> {
        val titles = listOf(
            "Vaathi Coming", "Master the Blaster", "Enjoy Enjaami",
            "Arabic Kuthu", "Kaavaalaa", "Aathi", "Aaluma Doluma",
            "Rowdy Baby", "Kannaana Kanney", "Thalli Pogathey"
        )
        
        val artists = listOf(
            "Anirudh Ravichander", "A.R. Rahman", "Yuvan Shankar Raja",
            "Sid Sriram", "Dhee", "Dhanush"
        )
        
        return (1..count).map { index ->
            Music(
                id = "tamil_$index",
                title = "${titles[index % titles.size]} ${if (index > titles.size) "(Remix)" else ""}",
                artist = artists[index % artists.size],
                album = "Tamil Super Hits ${index / 10 + 1}",
                duration = 185 + (index % 115),
                genre = "Tamil Film Music",
                mood = listOf("Energetic", "Romantic", "Party", "Chill")[index % 4],
                coverImageUrl = "tamil_${index % 10}",
                language = "Tamil",
                releaseYear = 2016 + (index % 9),
                playCount = 6500 + (index * 85)
            )
        }
    }
    
    private fun generateTeluguSongs(count: Int): List<Music> {
        val titles = listOf(
            "Butta Bomma", "Ramuloo Ramulaa", "Samajavaragamana",
            "Sarile Sarile", "Oo Antava", "Srivalli", "Kalaavathi",
            "Rang De", "Yenti Yenti", "Mind Block"
        )
        
        val artists = listOf(
            "Sid Sriram", "Devi Sri Prasad", "Thaman S",
            "Armaan Malik", "Shreya Ghoshal", "Anurag Kulkarni"
        )
        
        return (1..count).map { index ->
            Music(
                id = "telugu_$index",
                title = "${titles[index % titles.size]} ${index / titles.size + 1}",
                artist = artists[index % artists.size],
                album = "Telugu Chartbusters ${index / 10 + 1}",
                duration = 188 + (index % 112),
                genre = "Telugu Film Music",
                mood = listOf("Romantic", "Party", "Energetic", "Happy")[index % 4],
                coverImageUrl = "telugu_${index % 10}",
                language = "Telugu",
                releaseYear = 2017 + (index % 8),
                playCount = 6200 + (index * 88)
            )
        }
    }
    
    private fun generateMalayalamSongs(count: Int): List<Music> {
        val titles = listOf(
            "Jimikki Kammal", "Manikya Malaraya Poovi", "Parayuvaan",
            "Aarodum Parayathe", "Kannil Kannil", "Thalolam"
        )
        
        val artists = listOf(
            "Vineeth Sreenivasan", "Shaan Rahman", "Gopi Sundar",
            "KS Harisankar", "Vijay Yesudas"
        )
        
        return (1..count).map { index ->
            Music(
                id = "malayalam_$index",
                title = "${titles[index % titles.size]} Vol ${index / titles.size + 1}",
                artist = artists[index % artists.size],
                album = "Malayalam Melodies ${index / 10 + 1}",
                duration = 192 + (index % 108),
                genre = "Malayalam Film Music",
                mood = listOf("Romantic", "Chill", "Happy")[index % 3],
                coverImageUrl = "malayalam_${index % 6}",
                language = "Malayalam",
                releaseYear = 2016 + (index % 9),
                playCount = 5800 + (index * 75)
            )
        }
    }
}
