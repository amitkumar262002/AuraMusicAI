package com.example.auramusicai.ui.screens

import androidx.compose.foundation.layout.*
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.unit.dp
import androidx.navigation.NavDestination.Companion.hierarchy
import androidx.navigation.NavGraph.Companion.findStartDestination
import androidx.navigation.NavHostController
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.currentBackStackEntryAsState
import androidx.navigation.compose.rememberNavController
import com.example.auramusicai.navigation.BottomNavItem
import com.example.auramusicai.ui.theme.AuraPink
import com.example.auramusicai.ui.viewmodel.MusicViewModel

/**
 * Main screen with bottom navigation
 */
@Composable
fun MainScreen(
    viewModel: MusicViewModel,
    onNavigateToPlaylistDetail: (String) -> Unit,
    onNavigateToMusicPlayer: () -> Unit
) {
    val navController = rememberNavController()
    
    Scaffold(
        bottomBar = {
            BottomNavigationBar(navController = navController)
        }
    ) { paddingValues ->
        NavHost(
            navController = navController,
            startDestination = BottomNavItem.Home.route,
            modifier = Modifier.padding(paddingValues)
        ) {
            composable(BottomNavItem.Home.route) {
                EnhancedSpotifyHome(
                    viewModel = viewModel,
                    onPlaylistClick = onNavigateToPlaylistDetail,
                    onMusicPlayerClick = onNavigateToMusicPlayer
                )
            }
            
            composable(BottomNavItem.Discover.route) {
                DiscoverScreen(
                    viewModel = viewModel,
                    onPlaylistClick = onNavigateToPlaylistDetail
                )
            }
            
            composable(BottomNavItem.Favorites.route) {
                FavoritesScreen(viewModel = viewModel)
            }
            
            composable(BottomNavItem.Settings.route) {
                SettingsScreen(viewModel = viewModel)
            }
        }
    }
}

/**
 * Bottom navigation bar with icon and labels
 */
@Composable
fun BottomNavigationBar(
    navController: NavHostController
) {
    val items = listOf(
        BottomNavItem.Home to Icons.Default.Home,
        BottomNavItem.Discover to Icons.Default.Explore,
        BottomNavItem.Favorites to Icons.Default.Favorite,
        BottomNavItem.Settings to Icons.Default.Settings
    )
    
    val navBackStackEntry by navController.currentBackStackEntryAsState()
    val currentDestination = navBackStackEntry?.destination
    
    NavigationBar(
        containerColor = MaterialTheme.colorScheme.surfaceVariant,
        tonalElevation = 8.dp
    ) {
        items.forEach { (item, icon) ->
            val selected = currentDestination?.hierarchy?.any { it.route == item.route } == true
            
            NavigationBarItem(
                icon = {
                    Icon(
                        imageVector = icon,
                        contentDescription = item.title,
                        modifier = Modifier.size(24.dp)
                    )
                },
                label = { Text(item.title) },
                selected = selected,
                onClick = {
                    if (!selected) {
                        navController.navigate(item.route) {
                            popUpTo(navController.graph.findStartDestination().id) {
                                saveState = true
                            }
                            launchSingleTop = true
                            restoreState = true
                        }
                    }
                },
                colors = NavigationBarItemDefaults.colors(
                    selectedIconColor = AuraPink,
                    selectedTextColor = AuraPink,
                    indicatorColor = AuraPink.copy(alpha = 0.2f),
                    unselectedIconColor = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.6f),
                    unselectedTextColor = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.6f)
                )
            )
        }
    }
}
