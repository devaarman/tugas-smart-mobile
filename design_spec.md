# UI/UX Design Specification for Kasir Mini Pro

## Current App Analysis

### Existing Screens and Components
- **SplashScreen**: Simple splash with POS icon on teal background
- **BusinessSetupScreen**: For initial business configuration
- **DashboardScreen**: Main overview screen
- **MainScreen**: Likely the main navigation hub
- **SalesScreen**: Sales management
- **AddSaleScreen**: Add new sales
- **ExpensesScreen**: Expense tracking

### Dependencies (from pubspec.yaml)
- flutter: sdk
- cupertino_icons: ^1.0.8
- http: ^1.2.1
- provider: ^6.1.2
- intl: ^0.19.0
- shared_preferences: ^2.2.3
- google_fonts: ^6.2.1

**Additional packages needed for redesign:**
- fl_chart: ^0.66.2 (for charts in Sales Report)
- flutter_svg: ^2.0.9 (for custom icons if needed)

## Professional Blue Color Scheme

- **Navy Blue (#0A1A3A)**: Primary color for headers, app bars, and primary buttons
- **Royal Blue (#1E3A8A)**: Secondary color for accents and secondary buttons
- **Professional Blue (#2563EB)**: Accent color for highlights and active states
- **Soft Sky Blue (#60A5FA)**: Light accent for backgrounds and subtle highlights
- **White (#FFFFFF)**: Primary background color
- **Soft Gray (#F1F5F9)**: Surface color for cards and secondary backgrounds

## Global Theme and Typography

### Theme
- **Material Design 3**: Use ThemeData with ColorScheme.fromSeed
- **Primary Color**: Navy Blue (#0A1A3A)
- **Secondary Color**: Royal Blue (#1E3A8A)
- **Tertiary Color**: Professional Blue (#2563EB)
- **Background**: White (#FFFFFF)
- **Surface**: Soft Gray (#F1F5F9)
- **Error**: Standard Material red (#D32F2F)

### Typography
- **Font Family**: Poppins (via google_fonts)
- **Display Large**: 57pt, Bold, Navy Blue
- **Headline Large**: 32pt, Bold, Navy Blue
- **Title Large**: 22pt, Medium, Navy Blue
- **Body Large**: 16pt, Regular, Soft Gray
- **Label Large**: 14pt, Medium, Professional Blue

## Component Styles

### Buttons
- **Primary Button**: ElevatedButton with Navy Blue background, white text, rounded corners (8px radius), 16px padding
- **Secondary Button**: OutlinedButton with Royal Blue border, Royal Blue text
- **Accent Button**: TextButton with Professional Blue text
- **Disabled State**: 50% opacity

### Cards
- **Background**: White
- **Elevation**: 2dp
- **Border Radius**: 12px
- **Padding**: 16px
- **Shadow**: Subtle with Soft Sky Blue tint

### Forms
- **Text Fields**: UnderlineInputBorder, focused border Professional Blue
- **Labels**: Body Large, Navy Blue
- **Error Text**: 12pt, red
- **Hint Text**: Body Large, Soft Gray

### AppBar
- **Background**: Navy Blue
- **Title**: White, Title Large
- **Actions**: White icons
- **Elevation**: 4dp

### Bottom Navigation
- **Background**: White
- **Selected Item**: Professional Blue icon and text
- **Unselected Item**: Soft Gray icon and text
- **Tabs**: 5 items (Dashboard, Transactions, Products, Reports, Settings)

### Charts
- **Library**: fl_chart
- **Colors**: Professional Blue for primary data, Soft Sky Blue for secondary
- **Background**: White
- **Grid Lines**: Soft Gray

### Icons
- **Style**: Material Icons, filled
- **Size**: 24px default
- **Color**: Navy Blue for primary, Soft Gray for secondary

## Screen Specifications

### Splash Screen
- **Background**: Navy Blue gradient (Navy Blue to Royal Blue)
- **Logo/Icon**: POS icon in white, 120px size
- **Animation**: Fade in logo over 2 seconds
- **Duration**: 3 seconds before navigation
- **Layout**: Centered icon with app name below in white, Title Large

### Login/Register Screens
- **Background**: White
- **Header**: App logo and "Welcome" title in Navy Blue
- **Form Fields**: Email and password fields with validation
- **Buttons**: Primary "Login" button, Secondary "Register" link
- **Social Login**: Optional Google/Facebook buttons with Soft Sky Blue background
- **Layout**: Column with centered form, 32px padding

### Dashboard Screen
- **AppBar**: "Dashboard" title
- **Content**: Grid of cards showing key metrics (Total Sales, Today's Revenue, etc.)
- **Charts**: Small bar chart for daily sales
- **Bottom Nav**: Active on Dashboard tab
- **Layout**: Column with scrollable list of metric cards

### Transaction Screen
- **AppBar**: "Transactions" with search icon
- **List**: Scrollable list of transaction cards
- **Filters**: Date range picker, category dropdown
- **FAB**: Add transaction button (Professional Blue)
- **Layout**: Column with filter bar, then list

### Product Management Screen
- **AppBar**: "Products" with add icon
- **List**: Grid/List of product cards with image, name, price, stock
- **Search**: Search bar at top
- **Categories**: Horizontal scrollable category chips
- **Layout**: Column with search, categories, then grid

### Sales Report Screen
- **AppBar**: "Reports" with filter icon
- **Charts**: Line chart for sales over time, pie chart for categories
- **Summary Cards**: Total sales, profit, etc.
- **Filters**: Date range, category
- **Layout**: Column with filters, summary cards, charts

### Settings Screen
- **AppBar**: "Settings"
- **Sections**: Profile, Notifications, Security, About
- **List Items**: Switch for toggles, navigation for sub-screens
- **Layout**: ListView with section headers

## Implementation Notes
- Ensure responsive design for mobile and tablet
- Use consistent spacing (8px increments)
- Implement dark mode support in future iterations
- Add loading states and error handling
- Use hero animations for transitions