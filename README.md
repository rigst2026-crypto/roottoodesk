# Roottoo Desk

## 1. Supabase
1. Create a project, open SQL Editor, run `schema.sql`.
2. Authentication: turn off new user sign-ups. Add each user (email + password) under Users, and add the same email to the `staff` table.
3. Copy the Project URL and anon key into `config.js`.

## 2. GitHub
Create a **private** repository, then in this folder:

    git init && git add . && git commit -m "Roottoo Desk"
    git branch -M main
    git remote add origin https://github.com/YOUR-USER/roottoo-desk.git
    git push -u origin main

## 3. Netlify
Add new site > Import an existing project > GitHub > pick the repository. No build command; publish directory `.`. Then Deploy.
