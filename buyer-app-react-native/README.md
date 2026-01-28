# B2B Buyer – React Native (Expo)

B2B buyer app with login, product listing (with search), and product detail.

## Features

- **Login** – Email/password sign-in (any values accepted for demo)
- **Product listing** – List of products with search by name, SKU, or category
- **Product detail** – View product details (SKU, price, min order, category)

## Run

```bash
cd buyer-app-react-native
npm install
npx expo start
```

Then press `a` for Android or `i` for iOS, or scan the QR code with Expo Go.

## Project structure

- `App.js` – Root with navigation and auth
- `src/context/AuthContext.js` – Auth state
- `src/data/products.js` – Mock products
- `src/screens/LoginScreen.js` – Login
- `src/screens/ProductListingScreen.js` – Listing + search
- `src/screens/ProductDetailScreen.js` – Product detail
