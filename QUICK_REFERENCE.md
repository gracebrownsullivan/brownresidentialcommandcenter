# 📋 BROWN RESIDENTIAL COMMAND CENTER - QUICK REFERENCE

## 🚀 TO UPDATE YOUR SITE (30 seconds)

### Windows Users:
**Double-click: `UPDATE.bat`**

### Mac Users:  
**Double-click: `update.sh`**

### Command Line Users:
```bash
npm run update
```

---

## ✏️ COMMON WORKFLOW CHANGES

### Change Task Timing
**File:** `/lib/workflows.ts`

**Find:**
```typescript
dueRule: "1-day after I submit the new Buyer into my CRM"
```

**Change to:**
```typescript
dueRule: "3-days after I submit the new Buyer into my CRM"
```

### Add New Task
**File:** `/lib/workflows.ts`

**Add anywhere in BUYER_WORKFLOW or SELLER_WORKFLOW:**
```typescript
{
  task: "Schedule Professional Photography",
  dueRule: "3-days after listing agreement signed", 
  notes: "Coordinate with photographer for optimal lighting"
},
```

### Change Task Description
**File:** `/lib/workflows.ts`

**Find any task and edit:**
```typescript
task: "Send Welcome Email and Buyer Packet",
notes: "Include pre-approval requirements and market overview" // ← Edit this
```

---

## 👥 TEAM ACCESS

**Your Team URL:** `https://[your-site-name].netlify.app`

**Team Instructions:**
1. Bookmark the URL
2. Sign up with their email address  
3. Start using immediately
4. Updates happen automatically - no action needed

---

## 🎯 WORKFLOW EDITING TIPS

### Safe Changes:
- ✅ Edit task descriptions and notes
- ✅ Change timing (1-day → 3-days)  
- ✅ Add new tasks
- ✅ Reorder tasks

### Be Careful With:
- ⚠️ Deleting tasks (may affect existing clients)
- ⚠️ Changing task IDs or structure
- ⚠️ Editing contract deadline calculations

### Test First:
```bash
npm run preview  # ← See changes before going live
npm run update   # ← Make live for team
```

---

## 🆘 QUICK FIXES

### "Changes not showing up":
- Wait 3-5 minutes after update
- Check for error messages
- Try hard refresh (Ctrl+F5)

### "Command not found":
- Make sure you're in the project folder
- Run: `npm install`

### "Deployment failed":
- Check your internet connection
- Run: `npx netlify login` again
- Try update again

### Emergency Rollback:
```bash
npx netlify rollback
```

---

## 📞 COMMON SCENARIOS

### **"I need to change buyer consultation from 1 day to 3 days"**
1. Open `/lib/workflows.ts`
2. Find: `"1-day after I submit the new Buyer"`
3. Change to: `"3-days after I submit the new Buyer"`
4. Save file
5. Double-click `UPDATE.bat`
6. Done! (2 minutes total)

### **"I want to add a social media task for sellers"**
1. Open `/lib/workflows.ts`
2. Find: `SELLER_WORKFLOW`
3. Add new task object with your description
4. Save file
5. Double-click `UPDATE.bat`
6. All new seller clients get this task automatically

### **"I made a mistake and need to undo"**
1. Run: `npx netlify rollback`
2. This restores the previous version
3. Make your correction
4. Run update again

---

## ✨ PRO TIPS

- **Make small changes frequently** rather than big changes rarely
- **Test with preview first** if you're unsure
- **Keep notes** of what you changed in case you need to reference later
- **Your team doesn't need to do anything** - updates are automatic

**Questions?** Check `SIMPLE_SETUP.md` for detailed instructions.
