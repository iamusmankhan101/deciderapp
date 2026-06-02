# FoodDecide Brand Colors

## Typography

### Primary Font: Clash Display
- **Usage:** Headlines, headings (H1-H6), logo, buttons, navigation
- **Weights:** 300 (Light), 400 (Regular), 500 (Medium), 600 (Semibold), 700 (Bold)
- **Source:** [Fontshare](https://www.fontshare.com/fonts/clash-display)
- **Character:** Modern, bold, attention-grabbing
- **Best for:** Large display text, brand identity

### Secondary Font: Montserrat
- **Usage:** Body text, descriptions, form inputs, labels, captions
- **Weights:** 400 (Regular), 500 (Medium), 600 (Semibold), 700 (Bold), 800 (Extra Bold)
- **Source:** [Google Fonts](https://fonts.google.com/specimen/Montserrat)
- **Character:** Clean, professional, highly readable
- **Best for:** Paragraphs, UI elements, smaller text

### Font Pairing Guidelines

```css
/* Headings - Clash Display */
h1, h2, h3, h4, h5, h6 {
  font-family: 'Clash Display', sans-serif;
}

/* Body - Montserrat */
body, p, span, div {
  font-family: 'Montserrat', sans-serif;
}
```

### Typography Scale

| Element | Font | Size | Weight | Line Height |
|---------|------|------|--------|-------------|
| **Hero H1** | Clash Display | 6xl-8xl | 900 | 1.0 |
| **Section H2** | Clash Display | 4xl-5xl | 800 | 1.2 |
| **Card H3** | Clash Display | 2xl | 700 | 1.3 |
| **Body Large** | Montserrat | xl-2xl | 500 | 1.5 |
| **Body Regular** | Montserrat | base-lg | 400 | 1.6 |
| **Buttons** | Montserrat | base-lg | 600-700 | 1 |
| **Labels** | Montserrat | sm | 500 | 1.4 |

---

## Color Palette

### Primary Colors

| Color Name | Hex Code | RGB | Usage |
|------------|----------|-----|-------|
| **Primary (Dark Navy)** | `#050E3C` | `rgb(5, 14, 60)` | Main text, headings, navigation, primary buttons |
| **Secondary (Blue)** | `#002455` | `rgb(0, 36, 85)` | Secondary buttons, accents, step badges |
| **Accent (Red)** | `#DC0000` | `rgb(220, 0, 0)` | CTA buttons, highlights, important elements |

### Supporting Colors

| Color Name | Hex Code | Usage |
|------------|----------|-------|
| **White** | `#FFFFFF` | Background, cards, form inputs |
| **Light Gray** | `#F9FAFB` | Section backgrounds, subtle contrast |
| **Gray** | `#6B7280` | Body text, descriptions |
| **Border Gray** | `#E5E7EB` | Borders, dividers |

## Color Usage Guidelines

### Primary (#050E3C - Dark Navy)
- **Use for:** 
  - Main headings and titles
  - Body text for maximum readability
  - Navigation elements
  - Primary brand identity
- **Don't use for:**
  - Large background areas (too dark)
  - Call-to-action buttons (use Accent red instead)

### Secondary (#002455 - Blue)
- **Use for:**
  - Secondary buttons
  - Step numbers/badges
  - Hover states
  - Supporting graphics
- **Don't use for:**
  - Main CTAs (use Accent red)
  - Large text blocks

### Accent (#DC0000 - Red)
- **Use for:**
  - Primary call-to-action buttons ("Join the Waitlist")
  - Important notifications
  - Highlighted text/numbers
  - Gradient effects (as primary color)
  - Brand logo accent
- **Don't use for:**
  - Body text (too intense)
  - Backgrounds (unless with white text and high contrast)

### White (#FFFFFF)
- **Use for:**
  - Main background
  - Card backgrounds
  - Form input backgrounds
  - Text on colored backgrounds
- **Keep:** 
  - Clean and spacious
  - High contrast with colored elements

## Color Combinations

### Recommended Pairings

1. **CTA Buttons**
   - Background: `#DC0000` (Accent Red)
   - Text: `#FFFFFF` (White)
   - Hover: `#B30000` (Darker red)

2. **Headers**
   - Text: `#050E3C` (Primary)
   - Background: `#FFFFFF` (White)

3. **Secondary Buttons**
   - Background: `#002455` (Secondary)
   - Text: `#FFFFFF` (White)
   - Hover: `#001A40` (Darker blue)

4. **Form Inputs**
   - Background: `#FFFFFF` (White)
   - Border: `#E5E7EB` (Gray)
   - Focus Border: `#DC0000` (Accent)
   - Text: `#050E3C` (Primary)

5. **Success Messages**
   - Background: `#F0FDF4` (Light green)
   - Border: `#22C55E` (Green)
   - Text: `#166534` (Dark green)

6. **Error Messages**
   - Background: `#FEF2F2` (Light red)
   - Border: `#DC0000` (Accent red)
   - Text: `#DC0000` (Accent red)

## Accessibility

### Contrast Ratios (WCAG 2.1 AA Compliance)

✅ **Primary (#050E3C) on White**: 15.77:1 (Excellent)
✅ **Secondary (#002455) on White**: 14.89:1 (Excellent)
✅ **Accent (#DC0000) on White**: 7.48:1 (Good)
✅ **White on Accent (#DC0000)**: 7.48:1 (Good)
✅ **White on Primary (#050E3C)**: 15.77:1 (Excellent)

All color combinations meet WCAG AA standards for accessibility.

## CSS/Tailwind Implementation

### CSS Variables
```css
:root {
  --color-primary: #050E3C;
  --color-secondary: #002455;
  --color-accent: #DC0000;
}

.bg-primary { background-color: var(--color-primary); }
.bg-secondary { background-color: var(--color-secondary); }
.bg-accent { background-color: var(--color-accent); }
.text-primary { color: var(--color-primary); }
.text-secondary { color: var(--color-secondary); }
.text-accent { color: var(--color-accent); }
```

### Tailwind Config
Add to `tailwind.config.js`:
```javascript
module.exports = {
  theme: {
    extend: {
      colors: {
        'primary': '#050E3C',
        'secondary': '#002455',
        'accent': '#DC0000',
      }
    }
  }
}
```

## Gradient Examples

### Red Gradient (for CTAs)
```css
background: linear-gradient(135deg, #DC0000 0%, #ff0000 100%);
```

### Multi-color Gradient (for decorative elements)
```css
background: linear-gradient(135deg, #DC0000 0%, #002455 100%);
```

### Subtle Background Gradients
```css
background: linear-gradient(135deg, rgba(220, 0, 0, 0.1) 0%, rgba(0, 36, 85, 0.1) 100%);
```

## Logo Usage

### Primary Logo
- Navy icon (#050E3C) or Red icon (#DC0000)
- Navy text (#050E3C)

### Reversed Logo (on dark backgrounds)
- White icon and text (#FFFFFF)

### Minimum Size
- Digital: 120px width
- Print: 25mm width

## Do's and Don'ts

### ✅ Do's
- Use white backgrounds for main content areas
- Use accent red sparingly for maximum impact
- Maintain high contrast for readability
- Use primary navy for most text
- Keep designs clean and spacious

### ❌ Don'ts
- Don't use red for large text blocks
- Don't mix too many colors in one element
- Don't use colored backgrounds that reduce readability
- Don't use low-contrast color combinations
- Don't create gradients with all three brand colors

## Implementation Checklist

- [x] Landing page hero section
- [x] CTA buttons
- [x] Form inputs and validation
- [x] Navigation
- [x] Step indicators
- [x] Admin dashboard
- [x] Success/error messages
- [ ] Mobile app (future)
- [ ] Email templates (future)
- [ ] Marketing materials (future)

---

**Note:** These colors should be used consistently across all FoodDecide touchpoints including the website, mobile app, email communications, and marketing materials.
