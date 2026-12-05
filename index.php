<?php
/**
 * CourtMate - Legal Assistance Platform
 * Main entry point for the application
 */

// Start session
session_start();

// Include authentication functions
require_once 'backend/auth.php';

// Check for remember me token if user is not authenticated
if (!isAuthenticated()) {
    checkRememberMe();
}

// Redirect based on authentication status and role
if (isAuthenticated()) {
    // User is logged in, redirect to appropriate dashboard
    if (hasRole('admin')) {
        header('Location: pages/admin-dashboard.php');
    } else {
        header('Location: pages/dashboard.php');
    }
} else {
    // User is not logged in, redirect to login page
    header('Location: pages/login.php');
}

exit;
?>