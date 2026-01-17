package com.example.auramusicai.ui.screens

import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.TrendingUp
import androidx.compose.material.icons.filled.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.example.auramusicai.data.models.Music
import com.example.auramusicai.ui.components.PlaylistCard
import com.example.auramusicai.ui.theme.*
import com.example.auramusicai.ui.viewmodel.MusicViewModel

/**
 * Home screen with AI recommendations and playlists
 */
@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun HomeScreen(
    viewModel: MusicViewModel,
    onPlaylistClick: (String) -> Unit,
    onMusicPlayerClick: () -> Unit
) {
    val uiState by viewModel.uiState.collectAsState()
    val currentSong by viewModel.currentSong.collectAsState()
    
    Column(
        modifier = Modifier
            .fillMaxSize()
            .background(MaterialTheme.colorScheme.background)
    ) {
        // Main content
        LazyColumn(
            modifier = Modifier
                .weight(1f)
                .fillMaxWidth(),
            contentPadding = PaddingValues(bottom = if (currentSong != null) 80.dp else 16.dp)
        ) {
            // Header with search
            item {
                Column(
                    modifier = Modifier
                        .fillMaxWidth()
                        .padding(16.dp)
                ) {
                    Text(
                        text = "Good ${getGreeting()}",
                        fontSize = 28.sp,
                        fontWeight = FontWeight.Bold,
                        color = MaterialTheme.colorScheme.onBackground
                    )
                    
                    Spacer(modifier = Modifier.height(8.dp))
                    
                    Text(
                        text = "What do you want to listen to?",
                        fontSize = 14.sp,
                        color = MaterialTheme.colorScheme.onBackground.copy(alpha = 0.6f)
                    )
                }
            }
            
            // AI Recommended Section
            if (uiState.recommendedPlaylists.isNotEmpty()) {
                item {
                    SectionHeader(
                        title = "AI Recommended for You",
                        icon = Icons.Default.AutoAwesome
                    )
                    
                    LazyRow(
                        contentPadding = PaddingValues(horizontal = 16.dp),
                        horizontalArrangement = Arrangement.spacedBy(16.dp)
                    ) {
                        items(uiState.recommendedPlaylists.take(5)) { playlist ->
                            PlaylistCard(
                                playlist = playlist,
                                onClick = { onPlaylistClick(playlist.id) }
                            )
                        }
                    }
                    
                    Spacer(modifier = Modifier.height(24.dp))
                }
            }
            
            // Popular Playlists
            if (uiState.allPlaylists.isNotEmpty()) {
                item {
                    SectionHeader(
                        title = "Popular Playlists",
                        icon = Icons.AutoMirrored.Filled.TrendingUp
                    )
                    
                    LazyRow(
                        contentPadding = PaddingValues(horizontal = 16.dp),
                        horizontalArrangement = Arrangement.spacedBy(16.dp)
                    ) {
                        items(uiState.allPlaylists.take(6)) { playlist ->
                            PlaylistCard(
                                playlist = playlist,
                                onClick = { onPlaylistClick(playlist.id) }
                            )
                        }
                    }
                    
                    Spacer(modifier = Modifier.height(24.dp))
                }
            }
            
            // Mood Categories
            item {
                SectionHeader(
                    title = "Browse by Mood",
                    icon = Icons.Default.Mood
                )
                
                LazyRow(
                    contentPadding = PaddingValues(horizontal = 16.dp),
                    horizontalArrangement = Arrangement.spacedBy(12.dp)
                ) {
                    items(listOf("Happy", "Sad", "Love", "Chill", "Workout")) { mood ->
                        MoodChip(mood = mood, onClick = { /* Filter by mood */ })
                    }
                }
                
                Spacer(modifier = Modifier.height(24.dp))
            }
            
            // Trending Songs
            if (uiState.trendingSongs.isNotEmpty()) {
                item {
                    SectionHeader(
                        title = "Trending Now",
                        icon = Icons.Default.Whatshot
                    )
                    
                    Spacer(modifier = Modifier.height(8.dp))
                }
                
                items(uiState.trendingSongs.take(5)) { song ->
                    SongItem(
                        song = song,
                        onClick = { viewModel.playSong(song, uiState.trendingSongs) },
                        onFavoriteClick = { viewModel.toggleFavorite(song.id) },
                        isFavorite = viewModel.isFavorite(song.id)
                    )
                }
            }
        }
        
        // Mini player bar
        currentSong?.let { song ->
            MiniPlayerBar(
                song = song,
                isPlaying = viewModel.isPlaying.collectAsState().value,
                onPlayPauseClick = { viewModel.togglePlayPause() },
                onClick = onMusicPlayerClick
            )
        }
    }
}

/**
 * Section header with title and icon
 */
@Composable
fun SectionHeader(
    title: String,
    icon: androidx.compose.ui.graphics.vector.ImageVector
) {
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .padding(horizontal = 16.dp, vertical = 8.dp),
        verticalAlignment = Alignment.CenterVertically
    ) {
        Icon(
            imageVector = icon,
            contentDescription = null,
            tint = AuraPink,
            modifier = Modifier.size(24.dp)
        )
        Spacer(modifier = Modifier.width(8.dp))
        Text(
            text = title,
            fontSize = 20.sp,
            fontWeight = FontWeight.Bold,
            color = MaterialTheme.colorScheme.onBackground
        )
    }
}

/**
 * Mood chip/category button
 */
@Composable
fun MoodChip(
    mood: String,
    onClick: () -> Unit
) {
    val gradientColors = when (mood) {
        "Happy" -> listOf(AuraPinkLight, AuraBlueLight)
        "Sad" -> listOf(AuraBlue, AuraBlueDark)
        "Love" -> listOf(AuraPink, AuraPinkDark)
        "Chill" -> listOf(AuraBlueLight, AuraBlue)
        "Workout" -> listOf(AuraPinkDark, AuraPink)
        else -> listOf(AuraPink, AuraBlue)
    }
    
    Surface(
        modifier = Modifier
            .clip(RoundedCornerShape(20.dp))
            .clickable(onClick = onClick),
        color = Color.Transparent
    ) {
        Box(
            modifier = Modifier
                .background(Brush.linearGradient(gradientColors))
                .padding(horizontal = 20.dp, vertical = 12.dp)
        ) {
            Text(
                text = mood,
                color = Color.White,
                fontWeight = FontWeight.SemiBold,
                fontSize = 14.sp
            )
        }
    }
}

/**
 * Mini player bar at the bottom
 */
@Composable
fun MiniPlayerBar(
    song: Music,
    isPlaying: Boolean,
    onPlayPauseClick: () -> Unit,
    onClick: () -> Unit
) {
    Surface(
        modifier = Modifier
            .fillMaxWidth()
            .height(72.dp)
            .clickable(onClick = onClick),
        color = MaterialTheme.colorScheme.surfaceVariant,
        shadowElevation = 8.dp
    ) {
        Row(
            modifier = Modifier
                .fillMaxSize()
                .padding(horizontal = 16.dp),
            verticalAlignment = Alignment.CenterVertically
        ) {
            // Album art
            Box(
                modifier = Modifier
                    .size(48.dp)
                    .clip(RoundedCornerShape(8.dp))
                    .background(
                        Brush.linearGradient(
                            colors = listOf(AuraPink, AuraBlue)
                        )
                    ),
                contentAlignment = Alignment.Center
            ) {
                Icon(
                    imageVector = Icons.Default.MusicNote,
                    contentDescription = null,
                    tint = Color.White
                )
            }
            
            Spacer(modifier = Modifier.width(12.dp))
            
            // Song info
            Column(
                modifier = Modifier.weight(1f)
            ) {
                Text(
                    text = song.title,
                    fontSize = 14.sp,
                    fontWeight = FontWeight.Medium,
                    color = MaterialTheme.colorScheme.onSurface,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )
                Text(
                    text = song.artist,
                    fontSize = 12.sp,
                    color = MaterialTheme.colorScheme.onSurface.copy(alpha = 0.6f),
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )
            }
            
            // Play/Pause button
            IconButton(onClick = onPlayPauseClick) {
                Icon(
                    imageVector = if (isPlaying) Icons.Default.Pause else Icons.Default.PlayArrow,
                    contentDescription = if (isPlaying) "Pause" else "Play",
                    tint = AuraPink,
                    modifier = Modifier.size(32.dp)
                )
            }
        }
    }
}

/**
 * Get greeting based on time of day
 */
private fun getGreeting(): String {
    val hour = java.util.Calendar.getInstance().get(java.util.Calendar.HOUR_OF_DAY)
    return when (hour) {
        in 5..11 -> "Morning"
        in 12..16 -> "Afternoon"
        in 17..21 -> "Evening"
        else -> "Night"
    }
}
