package com.example.auramusicai.navigation

/**
 * Navigation routes for the app
 */
sealed class Screen(val route: String) {
    object Splash : Screen("splash")
    object Login : Screen("login")
    object Main : Screen("main")
    object PlaylistDetail : Screen("playlist_detail/{playlistId}") {
        fun createRoute(playlistId: String) = "playlist_detail/$playlistId"
    }
    object MusicPlayer : Screen("music_player")
}

/**
 * Bottom navigation items
 */
sealed class BottomNavItem(val route: String, val title: String) {
    object Home : BottomNavItem("home", "Home")
    object Discover : BottomNavItem("discover", "Discover")
    object Favorites : BottomNavItem("favorites", "Favorites")
    object Settings : BottomNavItem("settings", "Settings")
}
