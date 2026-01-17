package com.example.auramusicai

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.lifecycle.viewmodel.compose.viewModel
import androidx.navigation.NavType
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.rememberNavController
import androidx.navigation.navArgument
import com.example.auramusicai.navigation.Screen
import com.example.auramusicai.ui.screens.*
import com.example.auramusicai.ui.theme.AuraMusicAITheme
import com.example.auramusicai.ui.viewmodel.MusicViewModel

/**
 * Main Activity - Entry point of Aura Music AI app
 * Handles navigation between splash, login, main app, and music player
 */
class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        
        setContent {
            val viewModel: MusicViewModel = viewModel()
            val isDarkTheme by viewModel.isDarkTheme.collectAsState()
            
            // Load favorites from preferences on app start
            LaunchedEffect(Unit) {
                viewModel.loadFavorites(this@MainActivity)
            }
            
            // Save favorites when app goes to background
            DisposableEffect(Unit) {
                onDispose {
                    viewModel.saveFavorites(this@MainActivity)
                }
            }
            
            AuraMusicAITheme(darkTheme = isDarkTheme) {
                AuraMusicAIApp(viewModel = viewModel)
            }
        }
    }
}

/**
 * Main app composable with navigation
 */
@Composable
fun AuraMusicAIApp(
    viewModel: MusicViewModel
) {
    val navController = rememberNavController()
    
    NavHost(
        navController = navController,
        startDestination = Screen.Splash.route,
        modifier = Modifier.fillMaxSize()
    ) {
        // Splash Screen
        composable(Screen.Splash.route) {
            SplashScreen(
                onNavigateToLogin = {
                    navController.navigate(Screen.Login.route) {
                        popUpTo(Screen.Splash.route) { inclusive = true }
                    }
                }
            )
        }
        
        // Premium Login Screen
        composable(Screen.Login.route) {
            PremiumLoginScreen(
                onLoginSuccess = { userName ->
                    navController.navigate(Screen.Main.route) {
                        popUpTo(Screen.Login.route) { inclusive = true }
                    }
                },
                onGuestClick = {
                    navController.navigate(Screen.Main.route) {
                        popUpTo(Screen.Login.route) { inclusive = true }
                    }
                }
            )
        }
        
        // Main Screen with Bottom Navigation
        composable(Screen.Main.route) {
            MainScreen(
                viewModel = viewModel,
                onNavigateToPlaylistDetail = { playlistId ->
                    navController.navigate(Screen.PlaylistDetail.createRoute(playlistId))
                },
                onNavigateToMusicPlayer = {
                    navController.navigate(Screen.MusicPlayer.route)
                }
            )
        }
        
        // Playlist Detail Screen
        composable(
            route = Screen.PlaylistDetail.route,
            arguments = listOf(
                navArgument("playlistId") { type = NavType.StringType }
            )
        ) { backStackEntry ->
            val playlistId = backStackEntry.arguments?.getString("playlistId") ?: ""
            PlaylistDetailScreen(
                playlistId = playlistId,
                viewModel = viewModel,
                onBackClick = { navController.navigateUp() }
            )
        }
        
        // Music Player Screen
        composable(Screen.MusicPlayer.route) {
            MusicPlayerScreen(
                viewModel = viewModel,
                onBackClick = { navController.navigateUp() }
            )
        }
    }
}