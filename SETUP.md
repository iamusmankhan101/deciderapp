# 🚀 Quick Setup Guide for FoodDecide Waitlist

## One-Time Setup

### 1. Add Ruby to your PATH

Open your terminal and run:

```bash
echo 'export PATH="/usr/local/opt/ruby/bin:/usr/local/lib/ruby/gems/4.0.0/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

This ensures Ruby and Rails commands work every time you open a terminal.

### 2. Install Dependencies

```bash
cd "/Users/imac/Desktop/CODES'/food decision app/waitlist"
bundle install
```

### 3. Setup Database

```bash
rails db:migrate
```

## Starting the App

Every time you want to run the waitlist:

```bash
cd "/Users/imac/Desktop/CODES'/food decision app/waitlist"
bin/dev
```

Then open your browser to:
- **Landing Page**: http://localhost:3000
- **Admin Dashboard**: http://localhost:3000/admin

## Stopping the App

Press `Ctrl + C` in the terminal where the server is running.

## Quick Commands

```bash
# View all signups in terminal
rails console
WaitlistSignup.all
exit

# Reset database (careful - deletes all data!)
rails db:reset

# Check how many signups you have
rails runner "puts WaitlistSignup.count"

# Export emails to a file
rails runner "puts WaitlistSignup.pluck(:email).join(', ')" > emails.txt
```

## First Time User?

1. Start the server: `bin/dev`
2. Open http://localhost:3000
3. Test the form with your email
4. Check the admin at http://localhost:3000/admin
5. See your signup appear!

## Troubleshooting

**Server won't start?**
```bash
# Kill any existing Rails servers
pkill -f puma
# Try again
bin/dev
```

**Seeing old design?**
- Hard refresh your browser: `Cmd + Shift + R` (Mac) or `Ctrl + Shift + R` (Windows)

**Changes not showing?**
- Stop server (Ctrl + C)
- Restart: `bin/dev`

## Need Help?

Check the full README_WAITLIST.md for detailed documentation.
