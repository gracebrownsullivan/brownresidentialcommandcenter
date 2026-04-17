# 🚀 SUPER-SIMPLE SETUP GUIDE
## One-Time Setup (10 Minutes Total)

### Step 1: Install Node.js (if not already installed)
1. Go to [nodejs.org](https://nodejs.org)
2. Download and install the "LTS" version
3. Restart your computer

### Step 2: Open Command Prompt/Terminal
**Windows**: Press `Win + R`, type `cmd`, press Enter
**Mac**: Press `Cmd + Space`, type `terminal`, press Enter

### Step 3: Install Dependencies (2 minutes)
```bash
# Navigate to your project folder
cd brown-residential-command-center

# Install everything needed
npm install
```

### Step 4: Setup Netlify (3 minutes)
```bash
# Login to Netlify
npx netlify login
# ↑ This opens your browser to sign in

# Connect this folder to Netlify
npx netlify init
# ↑ Follow the prompts:
# - "Create & configure a new site"
# - Choose your team
# - Site name: "brown-residential-command" (or whatever you prefer)
```

### Step 5: Add Environment Variables (2 minutes)
```bash
# Set your Supabase credentials
npx netlify env:set NEXT_PUBLIC_SUPABASE_URL "https://your-project-ref.supabase.co"
npx netlify env:set NEXT_PUBLIC_SUPABASE_ANON_KEY "your-anon-key-here"
```

### Step 6: First Deployment (2 minutes)
```bash
# Deploy your site for the first time
npm run update
```

**🎉 DONE!** Your site is now live and your team can access it.

---

## 💫 DAILY USE (30 seconds each time)

### Option 1: Command Line (Fastest)
```bash
npm run update
```

### Option 2: Double-Click (Easiest)
**Windows**: Double-click `UPDATE.bat`
**Mac**: Double-click `update.sh`

### Option 3: Quick Preview First
```bash
npm run preview  # ← Test changes before going live
npm run update   # ← Make it live for your team
```

---

## 🎯 YOUR WORKFLOW CHANGE PROCESS

### Making Workflow Changes:
1. **Edit** `/lib/workflows.ts` in any text editor
2. **Save** the file
3. **Run update** (double-click or `npm run update`)
4. **Done!** Team has immediate access

### Example Edit:
```typescript
// Change this timing in workflows.ts:
dueRule: "1-day after I submit the new Buyer into my CRM"

// To this:
dueRule: "3-days after I submit the new Buyer into my CRM"
```

### After Editing:
- **Save the file**
- **Double-click UPDATE.bat** (Windows) or **update.sh** (Mac)
- **Wait 2-3 minutes** for deployment
- **Team automatically has the changes**

---

## 📱 TEAM ACCESS

**Give your team this URL** (you'll get it after first deployment):
`https://brown-residential-command.netlify.app`

**They can:**
- ✅ Bookmark it on all devices
- ✅ Access from anywhere with internet
- ✅ Always see your latest changes automatically
- ✅ Sign in once and stay signed in

**They never need to:**
- ❌ Download new files
- ❌ Install anything
- ❌ Update bookmarks
- ❌ Clear cache or refresh

---

## 🆘 TROUBLESHOOTING

### "Command not found" error:
- Install Node.js from nodejs.org
- Restart your computer
- Try again

### "Not logged in to Netlify":
```bash
npx netlify logout
npx netlify login
```

### Changes not showing up:
- Wait 3-5 minutes after running update
- Check for error messages in command output
- Try: `npm run preview` first to test

### Emergency rollback:
```bash
npx netlify sites:list
npx netlify rollback
```

---

## 🎉 THAT'S IT!

**One-time setup**: 10 minutes
**Every workflow change**: 30 seconds  
**Team access**: Instant, always current

You now have the simplest possible deployment system while maintaining all the professional benefits of a modern web application!
