package com.example.auramusicai.ui.screens

import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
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
import com.example.auramusicai.ui.components.AlbumArtCard
import com.example.auramusicai.ui.components.SongAlbumArt
import com.example.auramusicai.ui.viewmodel.MusicViewModel
import com.example.auramusicai.ui.theme.AuraBlue
import com.example.auramusicai.ui.theme.AuraPink
import kotlinx.coroutines.launch

/**
 * Enhanced Spotify-style home screen with beautiful album art
 */
@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun EnhancedSpotifyHome(
    viewModel: MusicViewModel,
    onPlaylistClick: (String) -> Unit,
    onMusicPlayerClick: () -> Unit
) {
    val uiState by viewModel.uiState.collectAsState()
    val currentSong by viewModel.currentSong.collectAsState()
    val isPlaying by viewModel.isPlaying.collectAsState()
    var selectedTab by remember { mutableStateOf(0) } // 0=All, 1=Music, 2=Podcasts
    val snackbarHostState = remember { SnackbarHostState() }
    val coroutineScope = rememberCoroutineScope()

    Box(
        modifier = Modifier
            .fillMaxSize()
            .background(
                Brush.verticalGradient(
                    colors = listOf(
                        Color(0xFF1A1A2E),
                        Color(0xFF16213E),
                        Color(0xFF0F3460)
                    )
                )
            )
    ) {
        LazyColumn(
            modifier = Modifier.fillMaxSize(),
            contentPadding = PaddingValues(bottom = if (currentSong != null) 140.dp else 80.dp)
        ) {
            // Spacer for status bar
            item {
                Spacer(modifier = Modifier.height(16.dp))
            }
            
            // Category Tabs
            item {
                SpotifyCategoryTabs(
                    selectedTab = selectedTab,
                    onTabSelected = { selectedTab = it }
                )
            }
            
            item { Spacer(modifier = Modifier.height(24.dp)) }
            
            // Content based on selected tab
            if (selectedTab == 2) {
                // Podcasts content
                item {
                    // PodcastsScreen() // Assuming you have a podcasts screen
                }
            } else {
                // Music content
                // Hot Hits Hindi Section
                item {
                    SpotifySectionTitle(
                        title = "Hot Hits Hindi",
                        subtitle = "More like",
                        showAll = true,
                        onShowAllClick = {
                            coroutineScope.launch {
                                snackbarHostState.showSnackbar(
                                    message = "View all Hindi hits in Discover tab 🔥",
                                    duration = SnackbarDuration.Short
                                )
                            }
                        }
                    )
                }
                
                item {
                    LazyRow(
                        horizontalArrangement = Arrangement.spacedBy(16.dp),
                        contentPadding = PaddingValues(horizontal = 16.dp)
                    ) {
                        items(uiState.allPlaylists.take(6)) { playlist ->
                            AlbumArtCard(
                                playlist = playlist,
                                onClick = {
                                    if (playlist.songs.isNotEmpty()) {
                                        viewModel.playSong(playlist.songs.first(), playlist.songs)
                                    }
                                }
                            )
                        }
                    }
                }
                
                item { Spacer(modifier = Modifier.height(32.dp)) }
                
                // Recommended for today Section
                item {
                    SpotifySectionTitle(
                        title = "Recommended for today",
                        subtitle = "Inspired by your recent activity",
                        showAll = true,
                        onShowAllClick = {
                            coroutineScope.launch {
                                snackbarHostState.showSnackbar(
                                    message = "More recommendations in Library tab 📚",
                                    duration = SnackbarDuration.Short
                                )
                            }
                        }
                    )
                }
                
                item {
                    LazyRow(
                        horizontalArrangement = Arrangement.spacedBy(16.dp),
                        contentPadding = PaddingValues(horizontal = 16.dp)
                    ) {
                        items(uiState.recommendedPlaylists.take(6)) { playlist ->
                            AlbumArtCard(
                                playlist = playlist,
                                onClick = {
                                    if (playlist.songs.isNotEmpty()) {
                                        viewModel.playSong(playlist.songs.first(), playlist.songs)
                                    }
                                }
                            )
                        }
                    }
                }
                
                item { Spacer(modifier = Modifier.height(32.dp)) }
                
                // Trending Songs
                if (uiState.trendingSongs.isNotEmpty()) {
                    item {
                        SpotifySectionTitle(
                            title = "Trending Now",
                            subtitle = "Top songs in India",
                            showAll = false,
                            onShowAllClick = {}
                        )
                    }
                    
                    items(uiState.trendingSongs.take(5)) { song ->
                        SpotifySongRow(
                            song = song,
                            onClick = { viewModel.playSong(song, uiState.trendingSongs) },
                            onFavoriteClick = { viewModel.toggleFavorite(song.id) },
                            isFavorite = viewModel.isFavorite(song.id)
                        )
                    }
                }
            }
        }
        
        // Enhanced Mini Player
        if (currentSong != null) {
            EnhancedMiniPlayer(
                song = currentSong!!,
                isPlaying = isPlaying,
                onPlayPauseClick = { viewModel.togglePlayPause() },
                onPreviousClick = { viewModel.playPrevious() },
                onNextClick = { viewModel.playNext() },
                onPlayerClick = onMusicPlayerClick,
                modifier = Modifier
                    .align(Alignment.BottomCenter)
                    .padding(bottom = 56.dp)
            )
        }
        
        // Snackbar for Show All feedback
        SnackbarHost(
            hostState = snackbarHostState,
            modifier = Modifier
                .align(Alignment.BottomCenter)
                .padding(bottom = if (currentSong != null) 140.dp else 70.dp)
        )
    }
}

/**
 * Spotify-style category tabs
 */
@Composable
fun SpotifyCategoryTabs(
    selectedTab: Int,
    onTabSelected: (Int) -> Unit
) {
    val tabs = listOf("All", "Music", "Podcasts")
    
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .padding(horizontal = 16.dp),
        horizontalArrangement = Arrangement.spacedBy(8.dp)
    ) {
        tabs.forEachIndexed { index, tab ->
            val isSelected = selectedTab == index
            Surface(
                modifier = Modifier
                    .height(32.dp)
                    .clip(RoundedCornerShape(16.dp))
                    .clickable { onTabSelected(index) },
                color = if (isSelected) Color.White else Color.White.copy(alpha = 0.1f)
            ) {
                Box(
                    modifier = Modifier.padding(horizontal = 16.dp, vertical = 6.dp),
                    contentAlignment = Alignment.Center
                ) {
                    Text(
                        text = tab,
                        fontSize = 13.sp,
                        fontWeight = if (isSelected) FontWeight.Bold else FontWeight.Medium,
                        color = if (isSelected) Color.Black else Color.White
                    )
                }
            }
        }
    }
}

/**
 * Spotify-style section title
 */
@Composable
fun SpotifySectionTitle(
    title: String,
    subtitle: String = "",
    showAll: Boolean = false,
    onShowAllClick: () -> Unit = {}
) {
    Column(
        modifier = Modifier
            .fillMaxWidth()
            .padding(horizontal = 16.dp, vertical = 8.dp)
    ) {
        if (subtitle.isNotEmpty()) {
            Text(
                text = subtitle,
                fontSize = 13.sp,
                color = Color.White.copy(alpha = 0.7f),
                fontWeight = FontWeight.Normal
            )
            Spacer(modifier = Modifier.height(4.dp))
        }
        
        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.SpaceBetween,
            verticalAlignment = Alignment.CenterVertically
        ) {
            Text(
                text = title,
                fontSize = 22.sp,
                fontWeight = FontWeight.Bold,
                color = Color.White
            )
            
            if (showAll) {
                Text(
                    text = "Show all",
                    fontSize = 13.sp,
                    fontWeight = FontWeight.SemiBold,
                    color = Color.White.copy(alpha = 0.7f),
                    modifier = Modifier.clickable(onClick = onShowAllClick)
                )
            }
        }
    }
}

/**
 * Spotify-style song row
 */
@Composable
fun SpotifySongRow(
    song: com.example.auramusicai.data.models.Music,
    onClick: () -> Unit,
    onFavoriteClick: () -> Unit,
    isFavorite: Boolean
) {
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .clickable(onClick = onClick)
            .padding(horizontal = 16.dp, vertical = 8.dp),
        verticalAlignment = Alignment.CenterVertically
    ) {
        // Album art
        SongAlbumArt(
            coverUrl = song.coverImageUrl,
            songTitle = song.title,
            size = 56
        )
        
        Spacer(modifier = Modifier.width(12.dp))
        
        // Song info
        Column(
            modifier = Modifier.weight(1f)
        ) {
            Text(
                text = song.title,
                fontSize = 16.sp,
                fontWeight = FontWeight.Medium,
                color = Color.White,
                maxLines = 1,
                overflow = TextOverflow.Ellipsis
            )
            Spacer(modifier = Modifier.height(4.dp))
            Text(
                text = song.artist,
                fontSize = 14.sp,
                color = Color.White.copy(alpha = 0.6f),
                maxLines = 1,
                overflow = TextOverflow.Ellipsis
            )
        }
        
        // Favorite button
        IconButton(onClick = onFavoriteClick) {
            Icon(
                imageVector = if (isFavorite) Icons.Default.Favorite 
                             else Icons.Default.FavoriteBorder,
                contentDescription = if (isFavorite) "Remove from favorites" else "Add to favorites",
                tint = if (isFavorite) AuraPink else Color.White.copy(alpha = 0.5f),
                modifier = Modifier.size(24.dp)
            )
        }
    }
}

/**
 * Enhanced mini player with better design
 */
@Composable
fun EnhancedMiniPlayer(
    song: com.example.auramusicai.data.models.Music,
    isPlaying: Boolean,
    onPlayPauseClick: () -> Unit,
    onPreviousClick: () -> Unit,
    onNextClick: () -> Unit,
    onPlayerClick: () -> Unit,
    modifier: Modifier = Modifier
) {
    Card(
        modifier = modifier
            .fillMaxWidth()
            .padding(horizontal = 8.dp)
            .height(72.dp)
            .clickable(onClick = onPlayerClick),
        shape = RoundedCornerShape(8.dp),
        elevation = CardDefaults.cardElevation(defaultElevation = 8.dp),
        colors = CardDefaults.cardColors(
            containerColor = Color(0xFF282828)
        )
    ) {
        Row(
            modifier = Modifier
                .fillMaxSize()
                .padding(12.dp),
            verticalAlignment = Alignment.CenterVertically
        ) {
            // Album art
            SongAlbumArt(
                coverUrl = song.coverImageUrl,
                songTitle = song.title,
                size = 48
            )
            
            Spacer(modifier = Modifier.width(12.dp))
            
            // Song info
            Column(
                modifier = Modifier.weight(1f)
            ) {
                Text(
                    text = song.title,
                    fontSize = 14.sp,
                    fontWeight = FontWeight.SemiBold,
                    color = Color.White,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )
                Text(
                    text = song.artist,
                    fontSize = 12.sp,
                    color = Color.White.copy(alpha = 0.6f),
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )
            }
            
            // Playback controls
            Row(
                horizontalArrangement = Arrangement.spacedBy(4.dp),
                verticalAlignment = Alignment.CenterVertically
            ) {
                // Previous
                IconButton(
                    onClick = onPreviousClick,
                    modifier = Modifier.size(40.dp)
                ) {
                    Icon(
                        imageVector = Icons.Default.SkipPrevious,
                        contentDescription = "Previous",
                        tint = Color.White,
                        modifier = Modifier.size(28.dp)
                    )
                }
                
                // Play/Pause
                IconButton(
                    onClick = onPlayPauseClick,
                    modifier = Modifier.size(40.dp)
                ) {
                    Icon(
                        imageVector = if (isPlaying) Icons.Default.Pause 
                                     else Icons.Default.PlayArrow,
                        contentDescription = if (isPlaying) "Pause" else "Play",
                        tint = Color.White,
                        modifier = Modifier.size(32.dp)
                    )
                }
                
                // Next
                IconButton(
                    onClick = onNextClick,
                    modifier = Modifier.size(40.dp)
                ) {
                    Icon(
                        imageVector = Icons.Default.SkipNext,
                        contentDescription = "Next",
                        tint = Color.White,
                        modifier = Modifier.size(28.dp)
                    )
                }
            }
        }
    }
}
