# Book Sales System

## Overview
A cross-platform mobile and web application for selling books, built with Flutter.
Replaces the requested Glide app with a custom, professional codebase.

## Tech Stack
- **Framework**: Flutter (Dart)
- **State Management**: flutter_riverpod (Notifier)
- **Navigation**: go_router
- **UI**: Material 3 (with Custom Theme)
- **Data**: Mock Service (In-memory simulation of Users, Books, Orders)

## Features
### User
- **Authentication**: Login, Register (Mock).
- **Catalog**: View books, Filter by Genre, Search.
- **Book Details**: View description, price, add to cart.
- **Cart**: Manage items, Checkout.
- **Orders**: View order history and status.

### Admin
- **Dashboard**: Manage Books and Orders.
- **Book Management**: Add, Edit, Delete books.
- **Order Management**: Update order status (New -> Processing -> Sold).

## Architecture
- **Feature-first**: `lib/features/`
- **Data Layer**: `lib/src/data/` (Models, Services)
- **Core**: `lib/src/core/` (Router, Theme)

## Routes
- `/` - Catalog
- `/login` - Login
- `/register` - Register
- `/book/:id` - Details
- `/cart` - Cart
- `/orders` - My Orders
- `/admin` - Admin Dashboard

## Usage
- **Admin Login**: `admin@test.com` / `123456`
- **User Login**: `user@test.com` / `123456`
