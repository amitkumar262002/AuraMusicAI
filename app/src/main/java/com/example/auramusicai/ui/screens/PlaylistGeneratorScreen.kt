package com.example.auramusicai.ui.screens

import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.animation.slideInVertically
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.example.auramusicai.data.AIPlaylistGenerator
import com.example.auramusicai.data.models.Playlist
import com.example.auramusicai.ui.theme.*
import com.example.auramusicai.ui.viewmodel.MusicViewModel
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch

/**
 * Playlist Generator Screen - Main home screen for creating AI playlists
 */
@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun PlaylistGeneratorScreen(
    viewModel: MusicViewModel,
    onPlaylistClick: (String) -> Unit
) {
    var selectedMood by remember { mutableStateOf<String?>(null) }
    var selectedGenre by remember { mutableStateOf<String?>(null) }
    var artistName by remember { mutableStateOf("") }
    var showArtistInput by remember { mutableStateOf(false) }
    var generatedPlaylists by remember { mutableStateOf<List<Playlist>>(emptyList()) }
    var isGenerating by remember { mutableStateOf(false) }
    var showQuickPicks by remember { mutableStateOf(true) }
    
    val moods = AIPlaylistGenerator.getMoodSuggestions()
    val genres = AIPlaylistGenerator.getGenreSuggestions()
    val quickSuggestions = AIPlaylistGenerator.getQuickSuggestions()
    val trendingMood = AIPlaylistGenerator.getTrendingMood()
    val coroutineScope = rememberCoroutineScope()
    val uiState by viewModel.uiState.collectAsState()
    
    LazyColumn(
        modifier = Modifier
            .fillMaxSize()
            .background(MaterialTheme.colorScheme.background)
            .padding(horizontal = 16.dp),
        verticalArrangement = Arrangement.spacedBy(16.dp),
        contentPadding = PaddingValues(vertical = 16.dp)
    ) {
        // Header
        item {
            Column(
                horizontalAlignment = Alignment.CenterHorizontally,
                modifier = Modifier.fillMaxWidth()
            ) {
                Text(
                    text = "Create Your Perfect Playlist 🎶",
                    fontSize = 26.sp,
                    fontWeight = FontWeight.Bold,
                    color = MaterialTheme.colorScheme.onBackground,
                    textAlign = TextAlign.Center
                )
                Spacer(modifier = Modifier.height(8.dp))
                Text(
                    text = "Select your preferences and let AI create magic",
                    fontSize = 14.sp,
                    color = MaterialTheme.colorScheme.onBackground.copy(alpha = 0.7f),
                    textAlign = TextAlign.Center
                )
            }
        }
        
        // Quick Play - Trending Songs
        if (uiState.trendingSongs.isNotEmpty()) {
            item {
                Text(
                    text = "🎵 Quick Play - Trending Now",
                    fontSize = 20.sp,
                    fontWeight = FontWeight.Bold,
                    color = MaterialTheme.colorScheme.onBackground,
                    modifier = Modifier.padding(top = 8.dp)
                )
            }
            
            items(uiState.trendingSongs.take(3)) { song ->
                QuickPlaySongCard(
                    song = song,
                    onPlayClick = {
                        viewModel.playSong(song, uiState.trendingSongs)
                    },
                    onFavoriteClick = {
                        viewModel.toggleFavorite(song.id)
                    },
                    isFavorite = viewModel.isFavorite(song.id)
                )
            }
        }
        
        // Mood Selection
        item {
            SelectionSection(
                title = "🎭 Select Mood",
                icon = Icons.Default.Mood,
                items = moods,
                selectedItem = selectedMood,
                trendingItem = trendingMood,
                onItemSelected = { 
                    selectedMood = it
                    showQuickPicks = false
                }
            )
        }
        
        // Genre Selection
        item {
            SelectionSection(
                title = "🎸 Select Genre",
                icon = Icons.Default.MusicNote,
                items = genres,
                selectedItem = selectedGenre,
                onItemSelected = { 
                    selectedGenre = it
                    showQuickPicks = false
                }
            )
        }
        
        // Artist Input Toggle
        item {
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .clip(RoundedCornerShape(12.dp))
                    .background(MaterialTheme.colorScheme.surfaceVariant)
                    .clickable { showArtistInput = !showArtistInput }
                    .padding(16.dp),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically
            ) {
                Row(
                    verticalAlignment = Alignment.CenterVertically,
                    modifier = Modifier.weight(1f)
                ) {
                    Icon(
                        imageVector = Icons.Default.Person,
                        contentDescription = null,
                        tint = AuraPink,
                        modifier = Modifier.size(24.dp)
                    )
                    Spacer(modifier = Modifier.width(12.dp))
                    Text(
                        text = if (artistName.isBlank()) "Add Specific Artist (Optional)" else "Artist: $artistName",
                        fontSize = 16.sp,
                        fontWeight = FontWeight.Medium,
                        color = MaterialTheme.colorScheme.onSurface
                    )
                }
                Icon(
                    imageVector = if (showArtistInput) Icons.Default.ExpandLess else Icons.Default.ExpandMore,
                    contentDescription = null,
                    tint = MaterialTheme.colorScheme.onSurface.copy(alpha = 0.6f)
                )
            }
        }
        
        // Artist Input Field
        if (showArtistInput) {
            item {
                OutlinedTextField(
                    value = artistName,
                    onValueChange = { 
                        artistName = it
                        showQuickPicks = false
                    },
                    modifier = Modifier.fillMaxWidth(),
                    placeholder = { Text("e.g., Arijit Singh, Shreya Ghoshal") },
                    leadingIcon = {
                        Icon(Icons.Default.Search, contentDescription = null)
                    },
                    trailingIcon = {
                        if (artistName.isNotEmpty()) {
                            IconButton(onClick = { artistName = "" }) {
                                Icon(Icons.Default.Clear, contentDescription = "Clear")
                            }
                        }
                    },
                    shape = RoundedCornerShape(12.dp),
                    keyboardOptions = KeyboardOptions(imeAction = ImeAction.Done),
                    singleLine = true
                )
            }
        }
        
        // Generate Button
        item {
            Button(
                onClick = {
                    isGenerating = true
                    showQuickPicks = false
                    // Simulate AI processing
                    coroutineScope.launch {
                        delay(1000)
                        generatedPlaylists = AIPlaylistGenerator.generateMultiplePlaylists(
                            mood = selectedMood,
                            genre = selectedGenre,
                            artistName = artistName.takeIf { it.isNotBlank() },
                            count = 3
                        )
                        isGenerating = false
                    }
                },
                modifier = Modifier
                    .fillMaxWidth()
                    .height(56.dp),
                enabled = (selectedMood != null && selectedMood != "Any") || 
                         (selectedGenre != null && selectedGenre != "Any") || 
                         artistName.isNotBlank(),
                shape = RoundedCornerShape(16.dp),
                colors = ButtonDefaults.buttonColors(
                    containerColor = AuraPink,
                    disabledContainerColor = MaterialTheme.colorScheme.surfaceVariant
                )
            ) {
                if (isGenerating) {
                    CircularProgressIndicator(
                        modifier = Modifier.size(24.dp),
                        color = Color.White,
                        strokeWidth = 2.dp
                    )
                    Spacer(modifier = Modifier.width(12.dp))
                    Text("Generating...", fontSize = 18.sp, fontWeight = FontWeight.SemiBold)
                } else {
                    Icon(
                        imageVector = Icons.Default.AutoAwesome,
                        contentDescription = null,
                        modifier = Modifier.size(24.dp)
                    )
                    Spacer(modifier = Modifier.width(12.dp))
                    Text("Generate AI Playlist", fontSize = 18.sp, fontWeight = FontWeight.SemiBold)
                }
            }
        }
        
        // Quick Picks Section
        if (showQuickPicks && generatedPlaylists.isEmpty()) {
            item {
                Text(
                    text = "⚡ Quick Picks",
                    fontSize = 20.sp,
                    fontWeight = FontWeight.Bold,
                    color = MaterialTheme.colorScheme.onBackground,
                    modifier = Modifier.padding(top = 8.dp)
                )
            }
            
            item {
                Column(
                    verticalArrangement = Arrangement.spacedBy(8.dp)
                ) {
                    quickSuggestions.forEach { (mood, genre) ->
                        QuickPickCard(
                            mood = mood,
                            genre = genre,
                            onClick = {
                                selectedMood = mood
                                selectedGenre = genre
                                showQuickPicks = false
                            }
                        )
                    }
                }
            }
        }
        
        // Generated Playlists
        if (generatedPlaylists.isNotEmpty()) {
            item {
                Row(
                    modifier = Modifier
                        .fillMaxWidth()
                        .padding(top = 8.dp),
                    horizontalArrangement = Arrangement.SpaceBetween,
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Text(
                        text = "🎵 Generated Playlists",
                        fontSize = 20.sp,
                        fontWeight = FontWeight.Bold,
                        color = MaterialTheme.colorScheme.onBackground
                    )
                    TextButton(onClick = {
                        generatedPlaylists = emptyList()
                        selectedMood = null
                        selectedGenre = null
                        artistName = ""
                        showQuickPicks = true
                    }) {
                        Text("Clear", color = AuraPink)
                    }
                }
            }
            
            items(generatedPlaylists) { playlist ->
                GeneratedPlaylistCard(
                    playlist = playlist,
                    onPlayClick = {
                        // Play first song from the playlist
                        if (playlist.songs.isNotEmpty()) {
                            viewModel.playSong(playlist.songs.first(), playlist.songs)
                        }
                    },
                    onViewDetailsClick = { onPlaylistClick(playlist.id) }
                )
            }
        }
        
        // Bottom spacing
        item {
            Spacer(modifier = Modifier.height(80.dp))
        }
    }
}

/**
 * Selection section for mood or genre
 */
@Composable
fun SelectionSection(
    title: String,
    icon: androidx.compose.ui.graphics.vector.ImageVector,
    items: List<String>,
    selectedItem: String?,
    trendingItem: String? = null,
    onItemSelected: (String) -> Unit
) {
    Column {
        Row(
            verticalAlignment = Alignment.CenterVertically,
            modifier = Modifier.padding(bottom = 12.dp)
        ) {
            Icon(
                imageVector = icon,
                contentDescription = null,
                tint = AuraPink,
                modifier = Modifier.size(20.dp)
            )
            Spacer(modifier = Modifier.width(8.dp))
            Text(
                text = title,
                fontSize = 18.sp,
                fontWeight = FontWeight.SemiBold,
                color = MaterialTheme.colorScheme.onBackground
            )
        }
        
        LazyRow(
            horizontalArrangement = Arrangement.spacedBy(8.dp)
        ) {
            items(items) { item ->
                SelectionChip(
                    text = item,
                    isSelected = item == selectedItem,
                    isTrending = item == trendingItem,
                    onClick = { onItemSelected(item) }
                )
            }
        }
    }
}

/**
 * Selection chip for mood/genre
 */
@Composable
fun SelectionChip(
    text: String,
    isSelected: Boolean,
    isTrending: Boolean,
    onClick: () -> Unit
) {
    val backgroundColor = when {
        isSelected -> Brush.linearGradient(listOf(AuraPink, AuraBlue))
        else -> Brush.linearGradient(listOf(
            MaterialTheme.colorScheme.surfaceVariant,
            MaterialTheme.colorScheme.surfaceVariant
        ))
    }
    
    Box(
        modifier = Modifier
            .clip(RoundedCornerShape(20.dp))
            .background(backgroundColor)
            .clickable(onClick = onClick)
            .padding(horizontal = 16.dp, vertical = 10.dp)
    ) {
        Row(
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(6.dp)
        ) {
            if (isTrending && !isSelected) {
                Icon(
                    imageVector = Icons.Default.Whatshot,
                    contentDescription = "Trending",
                    tint = if (isSelected) Color.White else AuraPink,
                    modifier = Modifier.size(16.dp)
                )
            }
            Text(
                text = text,
                color = if (isSelected) Color.White else MaterialTheme.colorScheme.onSurface,
                fontWeight = if (isSelected) FontWeight.SemiBold else FontWeight.Medium,
                fontSize = 14.sp
            )
        }
    }
}

/**
 * Quick pick suggestion card
 */
@Composable
fun QuickPickCard(
    mood: String,
    genre: String,
    onClick: () -> Unit
) {
    Card(
        modifier = Modifier
            .fillMaxWidth()
            .clickable(onClick = onClick),
        shape = RoundedCornerShape(12.dp),
        colors = CardDefaults.cardColors(
            containerColor = MaterialTheme.colorScheme.surfaceVariant
        )
    ) {
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(16.dp),
            horizontalArrangement = Arrangement.SpaceBetween,
            verticalAlignment = Alignment.CenterVertically
        ) {
            Row(
                verticalAlignment = Alignment.CenterVertically
            ) {
                Box(
                    modifier = Modifier
                        .size(40.dp)
                        .clip(RoundedCornerShape(8.dp))
                        .background(Brush.linearGradient(listOf(AuraPink, AuraBlue))),
                    contentAlignment = Alignment.Center
                ) {
                    Icon(
                        imageVector = Icons.Default.MusicNote,
                        contentDescription = null,
                        tint = Color.White,
                        modifier = Modifier.size(20.dp)
                    )
                }
                Spacer(modifier = Modifier.width(12.dp))
                Column {
                    Text(
                        text = "$mood + $genre",
                        fontWeight = FontWeight.SemiBold,
                        fontSize = 16.sp,
                        color = MaterialTheme.colorScheme.onSurface
                    )
                    Text(
                        text = "Tap to generate",
                        fontSize = 12.sp,
                        color = MaterialTheme.colorScheme.onSurface.copy(alpha = 0.6f)
                    )
                }
            }
            Icon(
                imageVector = Icons.Default.ChevronRight,
                contentDescription = null,
                tint = MaterialTheme.colorScheme.onSurface.copy(alpha = 0.4f)
            )
        }
    }
}

/**
 * Generated playlist card
 */
@Composable
fun GeneratedPlaylistCard(
    playlist: Playlist,
    onPlayClick: () -> Unit,
    onViewDetailsClick: () -> Unit
) {
    Card(
        modifier = Modifier
            .fillMaxWidth()
            .clickable(onClick = onPlayClick),
        shape = RoundedCornerShape(16.dp),
        elevation = CardDefaults.cardElevation(defaultElevation = 2.dp)
    ) {
        Column {
            // Cover with gradient
            Box(
                modifier = Modifier
                    .fillMaxWidth()
                    .height(180.dp)
                    .background(
                        Brush.linearGradient(
                            colors = listOf(AuraPink, AuraBlue, AuraPinkLight),
                            start = Offset(0f, 0f),
                            end = Offset(1000f, 1000f)
                        )
                    ),
                contentAlignment = Alignment.Center
            ) {
                Column(
                    horizontalAlignment = Alignment.CenterHorizontally
                ) {
                    Icon(
                        imageVector = Icons.Default.AutoAwesome,
                        contentDescription = null,
                        tint = Color.White,
                        modifier = Modifier.size(48.dp)
                    )
                    Spacer(modifier = Modifier.height(8.dp))
                    Text(
                        text = "AI GENERATED",
                        color = Color.White.copy(alpha = 0.8f),
                        fontSize = 12.sp,
                        fontWeight = FontWeight.Bold
                    )
                }
            }
            
            // Info section
            Column(
                modifier = Modifier
                    .fillMaxWidth()
                    .background(MaterialTheme.colorScheme.surface)
                    .padding(16.dp)
            ) {
                Text(
                    text = playlist.name,
                    fontSize = 18.sp,
                    fontWeight = FontWeight.Bold,
                    color = MaterialTheme.colorScheme.onSurface,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )
                Spacer(modifier = Modifier.height(4.dp))
                Text(
                    text = playlist.description,
                    fontSize = 14.sp,
                    color = MaterialTheme.colorScheme.onSurface.copy(alpha = 0.7f),
                    maxLines = 2,
                    overflow = TextOverflow.Ellipsis
                )
                Spacer(modifier = Modifier.height(8.dp))
                Text(
                    "${playlist.getSongCount()} songs • ${playlist.getFormattedTotalDuration()}",
                    fontSize = 12.sp,
                    color = MaterialTheme.colorScheme.onSurface.copy(alpha = 0.5f)
                )
                
                Spacer(modifier = Modifier.height(12.dp))
                
                // Action buttons
                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.spacedBy(8.dp)
                ) {
                    Button(
                        onClick = onPlayClick,
                        modifier = Modifier.weight(1f),
                        colors = ButtonDefaults.buttonColors(
                            containerColor = AuraPink
                        ),
                        shape = RoundedCornerShape(10.dp)
                    ) {
                        Icon(
                            imageVector = Icons.Default.PlayArrow,
                            contentDescription = null,
                            modifier = Modifier.size(18.dp)
                        )
                        Spacer(modifier = Modifier.width(6.dp))
                        Text("Play Now", fontSize = 14.sp)
                    }
                    
                    OutlinedButton(
                        onClick = onViewDetailsClick,
                        modifier = Modifier.weight(1f),
                        shape = RoundedCornerShape(10.dp),
                        colors = ButtonDefaults.outlinedButtonColors(
                            contentColor = AuraBlue
                        )
                    ) {
                        Icon(
                            imageVector = Icons.Default.Visibility,
                            contentDescription = null,
                            modifier = Modifier.size(18.dp)
                        )
                        Spacer(modifier = Modifier.width(6.dp))
                        Text("View All", fontSize = 14.sp)
                    }
                }
            }
        }
    }
}
