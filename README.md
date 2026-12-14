# Supermarket Offers (Flutter)

A simple Flutter mobile application that lets users browse supermarket offers, search by product name, filter by supermarket and category, and view full offer details.

---

## 1. Approach to Build This App

1. **Data Setup**: Created 10 realistic sample grocery offers in `assets/data/offers.json` and registered the asset in `pubspec.yaml`.
2. **Data Layer**: Built `OfferModel` (`fromJson` + `savings` helper), `OffersLocalDataSource` (loads and decodes the JSON asset), and `OffersRepository` (abstracts data retrieval).
3. **State Management**: Added `OffersProvider` (`ChangeNotifier` via `provider`) to manage loading, error handling, search query, supermarket filter, and category filter.
4. **Reusable UI Widgets**: Split common UI pieces into `OfferCard`, `OfferImage`, `SupermarketBadge`, `DiscountBadge`, and `OffersStateView`.
5. **Screens & Navigation**:
   - `OffersListScreen`: Search bar, filter chips, responsive list/grid layout, pull-to-refresh, loading/error/empty states.
   - `OfferDetailsScreen`: Larger image, price breakdown & savings, description, validity period, and offer metadata.

---

## 2. Application Architecture & Key Technical Decisions

### Simple 3-Layer Structure
- **Data (`data/`)**: `OfferModel`, `OffersLocalDataSource`, and `OffersRepository` keep JSON parsing and data access separate from UI widgets.
- **Presentation State (`presentation/provider/`)**: `OffersProvider` handles business logic (fetching offers, filtering by search/supermarket/category, and tracking `isLoading` / `errorMessage`).
- **Presentation UI (`presentation/screens/`, `presentation/widgets/`)**: Stateless/lightweight widgets listen to `OffersProvider` and render UI cleanly.

### Key Decisions
- **`provider` (`ChangeNotifier`)**: Chosen because it is official, lightweight, easy to read, and avoids unnecessary boilerplate for a small screening app.
- **Local JSON asset**: Loaded via `rootBundle.loadString` so the app works reliably offline without needing an external backend server, while still keeping a repository layer ready to swap in a REST API later.
- **Responsive layout via `LayoutBuilder`**: Shows a 1-column `ListView` on phones (`< 600px`), 2-column `GridView` on medium screens (`600–949px`), and 3-column `GridView` on wide screens (`>= 950px`), plus a centered `maxWidth: 700` container on the details page.
- **Graceful image fallback**: `OfferImage` uses `Image.network` with a loading spinner and a fallback icon container if the device is offline or an image URL fails to load.
- **Styled supermarket placeholder logos**: `SupermarketBadge` assigns a consistent color and icon per supermarket so branding stays clear without needing external logo image assets.

---

## 3. Assumptions & Limitations

- **Static local dataset**: Offers are loaded from `assets/data/offers.json` rather than a live backend API; pull-to-refresh reloads the local asset.
- **Currency & dates**: Prices are formatted in USD (`$`) and validity dates (`validFrom`, `validUntil`) are displayed as `YYYY-MM-DD` strings from the JSON without timezone conversion or automatic expiration hiding.
- **Network images**: Product photos use Unsplash URLs in `offers.json`; when offline, the fallback grocery icon placeholder is shown instead.
- **Basic filtering**: Search matches `productName` (case-insensitive) and filters use single-select `All` + individual supermarket/category chips.
