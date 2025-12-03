# GitHub Repository Setup Instructions

## Step 1: Create New Repository on GitHub

Since you're logged into GitHub with **shanjithaarka@gmail.com** in your browser:

1. **Go to GitHub**: https://github.com/new

2. **Repository Settings**:
   - **Repository name**: `aarkaweb` (or `aarka-website`)
   - **Description**: `AARKA Web Application - Professional Flutter web app with Firebase backend`
   - **Visibility**: Choose `Private` (recommended) or `Public`
   - **Initialize this repository**: 
     - ❌ **Do NOT check** "Add a README file"
     - ❌ **Do NOT check** "Add .gitignore"
     - ❌ **Do NOT check** "Choose a license"
   
3. **Click**: "Create repository"

4. **Copy the repository URL** that appears (should be something like):
   ```
   https://github.com/shanjithaarka/aarkaweb.git
   ```

## Step 2: Update Local Git Configuration

Once you have the new repository URL, run these commands in the terminal:

```bash
# Navigate to project directory
cd /home/raj/Documents/aarkaweb

# Remove old remote
git remote remove origin

# Add new remote (replace with your actual URL)
git remote add origin https://github.com/shanjithaarka/aarkaweb.git

# Verify remote
git remote -v

# Push code to new repository
git push -u origin master
```

## Step 3: Set up Firebase Service Account for GitHub Actions

For the GitHub Actions deployment to work, you need to add a Firebase service account secret:

### 3.1: Generate Firebase Service Account Key

```bash
# Login to Firebase CLI (make sure you're logged in as client)
firebase login

# Generate service account key
firebase init hosting:github
```

Or manually:

1. Go to Firebase Console: https://console.firebase.google.com/project/aarka-projects/settings/serviceaccounts/adminsdk
2. Click "Generate new private key"
3. Download the JSON file
4. Copy the entire content of the JSON file

### 3.2: Add Secret to GitHub Repository

1. Go to your new GitHub repository
2. Click **Settings** → **Secrets and variables** → **Actions**
3. Click **New repository secret**
4. Name: `FIREBASE_SERVICE_ACCOUNT_AARKA_PROJECTS`
5. Value: Paste the entire JSON content from the service account key
6. Click **Add secret**

## Step 4: Test GitHub Actions

Once everything is set up:

1. Make a small change to any file
2. Commit and push:
   ```bash
   git add .
   git commit -m "Test GitHub Actions deployment"
   git push origin master
   ```
3. Go to GitHub repository → **Actions** tab
4. Watch the deployment workflow run
5. Verify deployment at: https://aarka-projects.web.app

## Alternative: Use Firebase CLI for Service Account

```bash
# This will automatically set up GitHub Actions
firebase init hosting:github

# Follow the prompts:
# - Select the repository: shanjithaarka/aarkaweb
# - Set up workflow to deploy on merge to main/master? Yes
# - Set up automatic deployment on pull requests? Optional
```

This will create the workflow and add the secret automatically!

---

**Ready to proceed?** Follow the steps above and let me know when you've created the repository!
