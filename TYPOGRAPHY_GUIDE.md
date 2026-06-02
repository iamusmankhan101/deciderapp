# FoodDecide Typography Guide

## Font Stack

### 1. Clash Display (Primary/Display Font)
**Where it's used:** Headlines, headings, logo, major CTAs, navigation

**Why Clash Display?**
- Modern, geometric sans-serif
- Bold and attention-grabbing
- Perfect for large display text
- Strong brand personality
- Excellent for digital interfaces

**Available Weights:**
- 200 (Extra Light)
- 300 (Light)
- 400 (Regular)
- 500 (Medium)
- 600 (Semibold)
- 700 (Bold)

**Source:** [Fontshare by Indian Type Foundry](https://www.fontshare.com/fonts/clash-display)

### 2. Montserrat (Secondary/Body Font)
**Where it's used:** Body text, descriptions, forms, UI elements, smaller text

**Why Montserrat?**
- Highly readable at all sizes
- Professional and clean
- Excellent for long-form content
- Pairs perfectly with Clash Display
- Great font metrics (x-height, spacing)

**Available Weights:**
- 400 (Regular)
- 500 (Medium)
- 600 (Semibold)
- 700 (Bold)
- 800 (Extra Bold)

**Source:** [Google Fonts](https://fonts.google.com/specimen/Montserrat)

---

## Implementation

### HTML/CSS
```html
<!-- In <head> -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://api.fontshare.com/v2/css?f[]=clash-display@200,400,700,500,600,300&display=swap" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600;700;800&display=swap" rel="stylesheet">

<style>
  body {
    font-family: 'Montserrat', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  }
  
  h1, h2, h3, h4, h5, h6, .heading-font {
    font-family: 'Clash Display', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  }
</style>
```

### Tailwind CSS Config
```javascript
// tailwind.config.js
module.exports = {
  theme: {
    extend: {
      fontFamily: {
        'display': ['Clash Display', 'sans-serif'],
        'body': ['Montserrat', 'sans-serif'],
        'sans': ['Montserrat', 'sans-serif'], // Default
      }
    }
  }
}
```

---

## Typography Examples

### Hero Section
```html
<!-- Giant headline - Clash Display -->
<h1 class="text-8xl font-black" style="font-family: 'Clash Display';">
  Stop scrolling.
  <span class="text-accent">Start eating.</span>
</h1>

<!-- Supporting text - Montserrat -->
<p class="text-2xl font-medium" style="font-family: 'Montserrat';">
  We decide what you should order in 30 seconds.
</p>
```

### Section Headers
```html
<!-- Section title - Clash Display -->
<h2 class="text-5xl font-black" style="font-family: 'Clash Display';">
  How it works
</h2>

<!-- Section description - Montserrat -->
<p class="text-xl" style="font-family: 'Montserrat';">
  Three steps to the perfect meal decision
</p>
```

### Card Components
```html
<!-- Card heading - Clash Display -->
<h3 class="text-2xl font-bold" style="font-family: 'Clash Display';">
  3 Quick Taps
</h3>

<!-- Card body - Montserrat -->
<p class="text-base" style="font-family: 'Montserrat';">
  Tell us your mood, craving, and budget.
</p>
```

### Buttons
```html
<!-- CTA Button - Montserrat (bold and clear) -->
<button class="text-lg font-bold" style="font-family: 'Montserrat';">
  Join the Waitlist →
</button>
```

### Navigation
```html
<!-- Logo - Clash Display -->
<span class="text-2xl font-bold heading-font">FoodDecide</span>

<!-- Nav links - Montserrat -->
<a href="#" class="text-sm font-semibold">Sign in</a>
```

---

## Typography Scale

### Desktop Sizes (Tailwind Classes)

| Element | Font | Class | Actual Size |
|---------|------|-------|-------------|
| **Hero H1** | Clash Display | `text-8xl font-black` | 96px / 6rem |
| **Page H1** | Clash Display | `text-6xl font-black` | 60px / 3.75rem |
| **Section H2** | Clash Display | `text-5xl font-black` | 48px / 3rem |
| **Card H3** | Clash Display | `text-2xl font-bold` | 24px / 1.5rem |
| **Large Body** | Montserrat | `text-2xl font-medium` | 24px / 1.5rem |
| **Body** | Montserrat | `text-lg` | 18px / 1.125rem |
| **Small Body** | Montserrat | `text-base` | 16px / 1rem |
| **Caption** | Montserrat | `text-sm` | 14px / 0.875rem |
| **Fine Print** | Montserrat | `text-xs` | 12px / 0.75rem |

### Mobile Sizes (Responsive)

```html
<!-- Hero that scales down on mobile -->
<h1 class="text-6xl md:text-7xl lg:text-8xl">
  Stop scrolling.
</h1>

<!-- Section headers -->
<h2 class="text-4xl md:text-5xl">
  How it works
</h2>

<!-- Body text remains consistent -->
<p class="text-lg md:text-xl">
  Supporting text
</p>
```

---

## Font Weight Usage

### Clash Display (Headings)

| Weight | Name | Usage |
|--------|------|-------|
| 700 | Bold | Main headlines, primary headings |
| 600 | Semibold | Subheadings, secondary headers |
| 500 | Medium | Navigation, smaller headings |
| 400 | Regular | Alternative headlines, soft emphasis |

### Montserrat (Body)

| Weight | Name | Usage |
|--------|------|-------|
| 800 | Extra Bold | Special emphasis in body text |
| 700 | Bold | Strong emphasis, button text |
| 600 | Semibold | Medium emphasis, labels |
| 500 | Medium | Supporting text, descriptions |
| 400 | Regular | Body paragraphs, normal text |

---

## Best Practices

### ✅ Do's

- Use **Clash Display** for all headlines to create strong visual hierarchy
- Use **Montserrat** for body text to ensure readability
- Keep heading weights bold (600-700) for maximum impact
- Use medium-to-semibold (500-600) for body text that needs emphasis
- Maintain consistent font sizes within similar UI elements

### ❌ Don'ts

- Don't use Clash Display for long paragraphs (hard to read)
- Don't mix too many font weights in one section
- Don't use light weights (200-300) for small text
- Don't use all caps for Montserrat body text (reduces readability)
- Don't go below 14px (text-sm) for body copy

---

## Accessibility

### Readability Guidelines

- **Minimum body text size:** 16px (text-base)
- **Maximum line length:** 65-75 characters
- **Line height:** 1.5-1.6 for body text
- **Line height:** 1.2-1.3 for headings
- **Letter spacing:** Default (don't alter unless necessary)

### Contrast Requirements

When using fonts with brand colors:
- **Primary (#050E3C) on White:** ✅ Excellent contrast
- **Accent (#DC0000) on White:** ✅ Good contrast
- **Gray (#6B7280) on White:** ✅ Good contrast

Always ensure text meets WCAG AA standards (4.5:1 for normal text, 3:1 for large text).

---

## Performance Tips

### Font Loading Strategy

```html
<!-- Preconnect to font sources -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

<!-- Load only needed weights -->
<link href="https://api.fontshare.com/v2/css?f[]=clash-display@400,600,700&display=swap" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600;700&display=swap" rel="stylesheet">
```

### Fallback Fonts

Always include fallback fonts:
```css
font-family: 'Clash Display', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
font-family: 'Montserrat', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
```

---

## Examples in FoodDecide

### Landing Page
- **"FoodDecide" logo:** Clash Display, Bold
- **"Stop scrolling. Start eating.":** Clash Display, Black (900)
- **Supporting paragraph:** Montserrat, Medium (500)
- **"Join the Waitlist" button:** Montserrat, Bold (700)
- **Section "How it works":** Clash Display, Black
- **Card headings:** Clash Display, Bold
- **Card descriptions:** Montserrat, Regular

### Admin Dashboard
- **"Waitlist Dashboard":** Clash Display, Bold
- **Stats numbers:** Clash Display, Bold
- **Table headers:** Montserrat, Semibold
- **Body text:** Montserrat, Regular

---

## Quick Reference

```css
/* Apply to headings */
.heading-font {
  font-family: 'Clash Display', sans-serif;
}

/* Apply to body */
.body-font {
  font-family: 'Montserrat', sans-serif;
}

/* Giant headlines */
.hero-text {
  font-family: 'Clash Display', sans-serif;
  font-size: 6rem;
  font-weight: 900;
  line-height: 1;
}

/* Body paragraphs */
.body-text {
  font-family: 'Montserrat', sans-serif;
  font-size: 1.125rem;
  font-weight: 400;
  line-height: 1.6;
}
```

---

**Remember:** Typography creates hierarchy, guides attention, and strengthens your brand. Clash Display gives FoodDecide a bold, modern personality, while Montserrat ensures your message is clear and easy to read.
