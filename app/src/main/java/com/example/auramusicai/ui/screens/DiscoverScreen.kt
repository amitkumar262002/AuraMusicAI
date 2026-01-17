package com.example.auramusicai.ui.screens

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.TrendingUp
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.example.auramusicai.ui.components.PlaylistCard
import com.example.auramusicai.ui.theme.AuraPink
import com.example.auramusicai.ui.viewmodel.MusicViewModel

/**
 * Discover Screen - Trending and popular playlists
 */
@Composable
fun DiscoverScreen(
    viewModel: MusicViewModel,
    onPlaylistClick: (String) -> Unit
) {
    val uiState by viewModel.uiState.collectAsState()
    
    LazyColumn(
        modifier = Modifier
            .fillMaxSize()
            .background(MaterialTheme.colorScheme.background)
            .padding(16.dp),
        verticalArrangement = Arrangement.spacedBy(16.dp)
    ) {
        // Header
        item {
            Row(
                verticalAlignment = Alignment.CenterVertically
            ) {
                Icon(
                    imageVector = Icons.AutoMirrored.Filled.TrendingUp,
                    contentDescription = null,
                    tint = AuraPink,
                    modifier = Modifier.size(32.dp)
                )
                Spacer(modifier = Modifier.width(12.dp))
                Text(
                    text = "Discover",
                    fontSize = 28.sp,
                    fontWeight = FontWeight.Bold,
                    color = MaterialTheme.colorScheme.onBackground
                )
            }
        }
        
        item {
            Text(
                text = "Trending & Popular Playlists",
                fontSize = 14.sp,
                color = MaterialTheme.colorScheme.onBackground.copy(alpha = 0.6f)
            )
        }
        
        // Trending Songs
        if (uiState.trendingSongs.isNotEmpty()) {
            item {
                Text(
                    text = "🔥 Trending Songs",
                    fontSize = 20.sp,
                    fontWeight = FontWeight.Bold,
                    color = MaterialTheme.colorScheme.onBackground,
                    modifier = Modifier.padding(top = 8.dp)
                )
            }
            
            items(uiState.trendingSongs) { song ->
                SongItem(
                    song = song,
                    onClick = { viewModel.playSong(song, uiState.trendingSongs) },
                    onFavoriteClick = { viewModel.toggleFavorite(song.id) },
                    isFavorite = viewModel.isFavorite(song.id)
                )
            }
        }
        
        // Popular Playlists
        if (uiState.allPlaylists.isNotEmpty()) {
            item {
                Text(
                    text = "⭐ Popular Playlists",
                    fontSize = 20.sp,
                    fontWeight = FontWeight.Bold,
                    color = MaterialTheme.colorScheme.onBackground,
                    modifier = Modifier.padding(top = 16.dp)
                )
            }
            
            items(uiState.allPlaylists) { playlist ->
                PlaylistCard(
                    playlist = playlist,
                    onClick = { onPlaylistClick(playlist.id) }
                )
                Spacer(modifier = Modifier.height(8.dp))
            }
        }
        
        // Bottom spacing
        item {
            Spacer(modifier = Modifier.height(80.dp))
        }
    }
}