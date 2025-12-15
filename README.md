# Kieza Laundry Landing Page

A modern, responsive landing page for Kieza Laundry built with Astro and Tailwind CSS.

## 🚀 Deployment

The project is configured for deployment to **Cloudflare Pages**.

### One-Click Deployment Script

We have included a convenient shell script to build and deploy the project automatically.

1.  **Make the script executable** (first time only):

    ```bash
    chmod +x deploy.sh
    ```

2.  **Run the deployment script**:
    ```bash
    ./deploy.sh
    ```

This script performs the following:

- Runs `npm run build` to generate the static site in the `dist/` folder.
- Deploys the `dist/` folder to Cloudflare Pages using `wrangler`.

### Manual Deployment

If you prefer to run the commands manually:

1.  **Build the project**:

    ```bash
    npm run build
    ```

2.  **Deploy to Cloudflare Pages**:
    ```bash
    npx wrangler pages deploy dist --project-name=kieza-laundry
    ```

> **Note:** If you haven't logged in to Wrangler on your machine, you will need to run `npx wrangler login` first.

## 🛠 Project Structure

```text
/
├── public/          # Static assets
├── src/
│   ├── components/  # UI Components (Hero, Services, Contact, etc.)
│   ├── layouts/     # Main layout file
│   └── pages/       # Page routes
└── deploy.sh        # Deployment script
```

## 🧞 Commands

All commands are run from the root of the project, from a terminal:

| Command           | Action                                       |
| :---------------- | :------------------------------------------- |
| `npm install`     | Installs dependencies                        |
| `npm run dev`     | Starts local dev server at `localhost:4321`  |
| `npm run build`   | Build your production site to `./dist/`      |
| `npm run preview` | Preview your build locally, before deploying |
| `./deploy.sh`     | Build and deploy to Cloudflare Pages         |
