# Educational App Blueprint

## Overview

This document outlines the structure, design, and features of the Educational App. It serves as a single source of truth for the application's development.

## Style and Design

- **Theming**: The app uses a premium Material 3 theme with a refined color palette, sophisticated typography, and updated component styles for a polished and modern user experience. It supports both light and dark modes, with a `ThemeProvider` to manage theme state. The theme includes a subtle texture for the main background.
- **Typography**: Custom fonts are implemented using the `google_fonts` package. The `montserrat`, `raleway`, and `roboto` fonts are used for different text styles.
- **Course Card**: The course card has been redesigned with a modern and visually appealing look, including a shadow effect and a progress bar.

## Features

- **Home Screen**: The home screen displays a list of courses in a grid view with a progress indicator for each course. It also includes an image slider, a search bar, and a navigation drawer.
- **Course Details Screen**: This screen shows the details of a selected course, including its title, description, and a list of subjects.
- **My Progress Screen**: This screen displays the user's overall progress with a circular progress indicator and a list of completed courses.
- **Profile Screen**: A polished profile screen that displays user information, settings options, and a "Get Premium" button.
- **Get Premium Screen**: A screen with a modern and persuasive design to encourage users to upgrade to a premium plan.
- **Navigation**: The app uses the `go_router` package for declarative navigation. Routes are defined for the home screen, the course details screen, and the my progress screen.
- **Search**: Users can search for courses by title.

## Current Plan

- [x] Create the basic app structure with a home screen and a course details screen.
- [x] Implement Material 3 theming with light and dark modes.
- [x] Use custom fonts with `google_fonts`.
- [x] Set up navigation with `go_router`.
- [x] Add a list of subjects to the course details screen.
- [x] Implement a progress indicator for each course.
- [x] Add a search functionality to the app.
- [x] Create a "My Progress" screen.
- [x] Update the course card design.
- [x] Implement a premium theme.
- [x] Create a Profile screen.
- [x] Create a "Get Premium" screen.
- [x] Add user avatar asset.
- [ ] Implement user authentication.
- [ ] Connect to a backend to fetch real data.
- [ ] Add animations and transitions.
