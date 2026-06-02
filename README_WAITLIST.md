# FoodDecide Waitlist 🍽️

A modern, beautifully designed waitlist landing page for the FoodDecide food decision engine app, built with Ruby on Rails and Tailwind CSS.

## ✨ Features

### Landing Page
- **Modern UI/UX Design**: Glassmorphism effects, gradients, and smooth animations
- **Responsive**: Works perfectly on mobile, tablet, and desktop
- **Hero Section**: Eye-catching headline with clear value proposition
- **Waitlist Form**: Simple name + email capture with validation
- **Live Counter**: Shows number of people who joined
- **How It Works**: 3-step process explanation
- **Problem Section**: Addresses user pain points
- **Trust Indicators**: "No spam", "Early access", "Unsubscribe anytime"
- **Smooth Animations**: Fade-in effects, floating elements, shimmer buttons

### Admin Dashboard
- **Overview Stats**: Total signups, today's count, weekly count
- **Signups Table**: All waitlist entries with timestamps
- **CSV Export**: Download your waitlist data
- **Clean Interface**: Modern dashboard design

### Technical Features
- Email validation and uniqueness
- Flash messages for success/error states
- SQLite database (easy to migrate to PostgreSQL)
- Clean MVC architecture
- Turbo for fast page transitions

## 🚀 Quick Start

### Prerequisites
- Ruby 4.0+ (installed via Homebrew)
- Rails 8.1+
- SQLite3

### Installation

1. **Navigate to the project**
   ```bash
   cd "/Users/imac/Desktop/CODES'/food decision app/waitlist"
   ```

2. **Set up Ruby path** (add to your `~/.zshrc` for permanent use)
   ```bash
   export PATH="/usr/local/opt/ruby/bin:/usr/local/lib/ruby/gems/4.0.0/bin:$PATH"
   ```

3. **Install dependencies**
   ```bash
   bundle install
   ```

4. **Set up database**
   ```bash
   rails db:migrate
   ```

5. **Start the server**
   ```bash
   bin/dev
   ```

6. **Visit the app**
   - Landing page: http://localhost:3000
   - Admin dashboard: http://localhost:3000/admin

## 📁 Project Structure

```
waitlist/
├── app/
│   ├── controllers/
│   │   ├── pages_controller.rb          # Landing page
│   │   ├── waitlist_signups_controller.rb  # Form submission
│   │   └── admin_controller.rb          # Admin dashboard
│   ├── models/
│   │   └── waitlist_signup.rb           # Database model
│   ├── views/
│   │   ├── pages/
│   │   │   └── home.html.erb            # Main landing page
│   │   ├── admin/
│   │   │   └── index.html.erb           # Admin dashboard
│   │   └── layouts/
│   │       └── application.html.erb     # Base layout
│   └── assets/
│       └── tailwind/
│           └── application.css          # Tailwind config
├── config/
│   ├── routes.rb                        # URL routing
│   └── database.yml                     # Database config
└── db/
    └── migrate/
        └── [timestamp]_create_waitlist_signups.rb
```

## 🎨 Customization

### Change Brand Name
Edit `app/views/pages/home.html.erb` and replace "FoodDecide" with your brand name.

### Modify Colors
The app uses an orange/amber gradient theme. To change:
- Orange shades: `orange-600`, `orange-700`, etc.
- Amber shades: `amber-600`, `amber-700`, etc.
- Replace with your preferred Tailwind color names

### Update Copy
All text content is in `app/views/pages/home.html.erb`. Edit the HTML to match your messaging.

### Add Email Notifications
To send welcome emails when users sign up:

1. Add a mailer:
   ```bash
   rails generate mailer WaitlistMailer welcome
   ```

2. Configure email service (SendGrid, Mailgun, etc.) in `config/environments/production.rb`

3. Call the mailer in `waitlist_signups_controller.rb` after successful signup

## 📊 View Signups

### Via Admin Dashboard
Visit: http://localhost:3000/admin

Features:
- See all signups with names, emails, and timestamps
- View statistics (total, today, this week)
- Export to CSV

### Via Rails Console
```bash
rails console
```

Then run:
```ruby
# View all signups
WaitlistSignup.all

# Count signups
WaitlistSignup.count

# Recent signups
WaitlistSignup.order(created_at: :desc).limit(10)

# Export emails
WaitlistSignup.pluck(:email)
```

## 🔒 Production Considerations

### Security
- Add HTTP Basic Auth to `/admin` route before deploying
- Use strong database passwords
- Enable HTTPS (SSL certificate)
- Set up CSRF protection (already included)

### Add Admin Authentication
Edit `app/controllers/admin_controller.rb`:

```ruby
class AdminController < ApplicationController
  http_basic_authenticate_with name: "admin", password: ENV['ADMIN_PASSWORD']
  
  def index
    @signups = WaitlistSignup.order(created_at: :desc)
  end
end
```

Then set environment variable:
```bash
export ADMIN_PASSWORD="your-secure-password"
```

### Database
For production, migrate to PostgreSQL:

1. Add to Gemfile:
   ```ruby
   gem 'pg'
   ```

2. Update `config/database.yml` production section

3. Run `bundle install` and `rails db:migrate`

## 🚢 Deployment

### Heroku
```bash
# Install Heroku CLI
brew install heroku

# Login
heroku login

# Create app
heroku create fooddecide-waitlist

# Add PostgreSQL
heroku addons:create heroku-postgresql:mini

# Deploy
git push heroku main

# Run migrations
heroku run rails db:migrate

# Open app
heroku open
```

### Railway
```bash
# Install Railway CLI
npm install -g @railway/cli

# Login
railway login

# Initialize
railway init

# Deploy
railway up
```

### Other Options
- Render.com (easy Rails deployment)
- Fly.io (modern platform)
- DigitalOcean App Platform
- AWS Elastic Beanstalk

## 📈 Analytics Integration

Add to `app/views/layouts/application.html.erb` before `</head>`:

```erb
<!-- Google Analytics -->
<script async src="https://www.googletagmanager.com/gtag/js?id=GA_MEASUREMENT_ID"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());
  gtag('config', 'GA_MEASUREMENT_ID');
</script>
```

## 🎯 Design Features

- **Inter Font**: Modern, clean typeface from Google Fonts
- **Glassmorphism**: Frosted glass effect on form
- **Gradient Text**: Orange-to-amber gradient on key text
- **Floating Animation**: Subtle background blob movement
- **Fade-in Animation**: Elements appear smoothly on load
- **Shimmer Effect**: Button hover animation
- **Smooth Scrolling**: Anchor links scroll smoothly
- **Hover States**: Interactive feedback on all buttons

## 📝 TODO / Future Enhancements

- [ ] Add email verification
- [ ] Send welcome emails to new signups
- [ ] Add referral tracking (who referred whom)
- [ ] Create email drip campaign
- [ ] Add social sharing buttons
- [ ] Show position in queue (You're #234)
- [ ] Add testimonials section
- [ ] Create blog/updates section
- [ ] Add FAQ section
- [ ] Implement A/B testing for copy
- [ ] Add Google Analytics events
- [ ] Create Twitter/Facebook meta tags for sharing

## 🐛 Troubleshooting

### Server won't start
```bash
# Kill existing Rails processes
pkill -f puma

# Restart
bin/dev
```

### Database issues
```bash
# Reset database
rails db:reset

# Or drop and recreate
rails db:drop db:create db:migrate
```

### Tailwind styles not loading
```bash
# Rebuild Tailwind
rails tailwindcss:build

# Or restart server
```

## 📞 Support

For issues or questions about the FoodDecide app, contact the development team.

## 📄 License

Proprietary - All rights reserved to FoodDecide

---

Built with ❤️ for FoodDecide
