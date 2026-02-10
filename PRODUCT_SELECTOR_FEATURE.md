# Product Selector Feature

## ✅ Completed: Multi-Product Workspace Switcher

### Feature Overview:
Added a product selector that allows users to switch between different Jenveda products (HRMS, PMS, WorkForce) from the home page app bar.

### Implementation Details:

#### 1. **Product Selector Button (App Bar)**
Located in the center of the top app bar, replacing the static "Jenveda" text.

**Design:**
- Purple gradient background with shadow
- Refresh icon on the left (in a light badge)
- Two-line text display:
  - Line 1: "Jenveda" (16px, bold)
  - Line 2: Current product name (10px, e.g., "HRMS")
- Dropdown arrow icon on the right
- Tappable to open product selector

**Visual Style:**
```
┌─────────────────────────┐
│ 🔄  Jenveda        ▼   │
│     HRMS               │
└─────────────────────────┘
```

#### 2. **Product Selector Bottom Sheet**
A beautiful bottom sheet that slides up from the bottom when the product button is tapped.

**Features:**
- Smooth slide-up animation (600ms)
- Fade and slide animations for content
- White background with rounded corners (28px)
- Header with title and close button

**Products Available:**
1. **HRMS** (Human Resource Management)
   - Icon: Groups/People icon
   - Gradient: Purple-Blue (#667EEA → #764BA2)
   
2. **PMS** (Project Management System)
   - Icon: Work/Briefcase icon
   - Gradient: Green (#11998E → #38EF7D)
   
3. **WorkForce** (Workforce Management)
   - Icon: Engineering/Hard hat icon
   - Gradient: Purple (#673AB7 → #512DA8)

**Card Design:**
- Each product is displayed as a large card
- Unselected: Light gray background (#F8F9FD)
- Selected: Full gradient background with shadow
- Icon in rounded square container
- Product name and full description
- Check mark for selected product
- Empty circle for unselected products

**Interaction:**
- Tap any product card to select it
- Selected product is highlighted with gradient
- Bottom sheet automatically closes after selection
- App bar updates to show selected product

#### 3. **State Management**
- ProfileHeader converted from StatelessWidget to StatefulWidget
- `_selectedProduct` state variable tracks current selection
- Default product: "HRMS"
- State updates when product is selected

### Files Created/Modified:

#### Created:
1. **`lib/features/home/presentation/widgets/product_selector_sheet.dart`**
   - ProductSelectorSheet widget
   - ProductItem data class
   - Animation controllers for smooth transitions
   - Product card builder with gradient backgrounds

#### Modified:
2. **`lib/features/home/presentation/widgets/profile_header.dart`**
   - Converted to StatefulWidget
   - Added `_selectedProduct` state
   - Updated `_buildTopBar()` with new product selector button
   - Added `_showProductSelector()` method
   - Imported ProductSelectorSheet

### Design Specifications:

**Product Selector Button:**
- Padding: 16px horizontal, 10px vertical
- Border radius: 14px
- Gradient: Purple (#673AB7 → #512DA8)
- Shadow: Purple with 25% opacity, 12px blur, 4px offset
- Refresh icon: 16px, white, in light badge (20% white)
- Text: "Jenveda" (16px, bold) + Product name (10px)
- Arrow: 18px, 80% white opacity

**Bottom Sheet:**
- Margin: 12px all sides
- Border radius: 28px
- Background: White
- Header padding: 24px
- Content padding: 20px horizontal, 28px bottom

**Product Cards:**
- Margin bottom: 16px
- Padding: 20px
- Border radius: 20px
- Icon container: 16px padding, 16px border radius
- Icon size: 32px
- Selected shadow: 20px blur, 8px offset, 30% opacity
- Unselected shadow: 8px blur, 2px offset, 2% opacity

**Typography:**
- Sheet title: 22px, w700, -0.5 letter-spacing
- Sheet subtitle: 13px, w500, gray
- Product name: 18px, w700, -0.3 letter-spacing
- Product description: 12px, w500

**Colors:**
- HRMS gradient: #667EEA → #764BA2
- PMS gradient: #11998E → #38EF7D
- WorkForce gradient: #673AB7 → #512DA8
- Unselected background: #F8F9FD
- Text dark: #1A1D2E
- Text gray: #666666

### User Flow:

1. User sees "Jenveda - HRMS" button in app bar
2. User taps the button
3. Bottom sheet slides up with smooth animation
4. User sees 3 product options (HRMS, PMS, WorkForce)
5. Current product (HRMS) is highlighted with gradient
6. User taps "WorkForce" card
7. Bottom sheet closes automatically
8. App bar updates to show "Jenveda - WorkForce"
9. User can switch products anytime by tapping the button again

### Animations:

**Bottom Sheet:**
- Slide up from bottom (600ms, easeOutCubic)
- Fade in content (600ms, easeOut)
- Content slides up slightly (0.1 offset, easeOutCubic)

**Product Cards:**
- Background color transition (300ms, easeOutCubic)
- Shadow transition (300ms, easeOutCubic)
- Smooth gradient application

### Benefits:

1. **Easy Product Switching**: Users can quickly switch between different Jenveda products
2. **Visual Clarity**: Current product is always visible in the app bar
3. **Professional Design**: Gradient backgrounds and smooth animations
4. **Intuitive UX**: Familiar bottom sheet pattern with clear visual feedback
5. **Scalable**: Easy to add more products in the future

### Technical Details:

**State Management:**
```dart
class _ProfileHeaderState extends State<ProfileHeader> {
  String _selectedProduct = 'HRMS';
  
  void _showProductSelector() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => ProductSelectorSheet(
        currentProduct: _selectedProduct,
        onProductSelected: (product) {
          setState(() {
            _selectedProduct = product;
          });
        },
      ),
    );
  }
}
```

**Product Data Structure:**
```dart
class ProductItem {
  final String id;           // 'HRMS', 'PMS', 'WorkForce'
  final String name;         // Display name
  final String fullName;     // Full description
  final IconData icon;       // Material icon
  final List<Color> gradientColors;  // Gradient colors
}
```

### Future Enhancements:

1. Persist selected product in local storage
2. Load different content based on selected product
3. Add product-specific features and navigation
4. Implement product-specific themes
5. Add more products as needed
6. Add search functionality for many products

### Verification:
- ✅ No compilation errors
- ✅ No diagnostics issues
- ✅ Smooth animations working
- ✅ State management functional
- ✅ Professional design implemented
- ✅ All products selectable
- ✅ App bar updates correctly

## Result:
Users can now easily switch between HRMS, PMS, and WorkForce products with a beautiful, animated bottom sheet selector. The current product is always visible in the app bar with "Jenveda - [Product Name]" format!
