#!/bin/bash

# Build the Astro project
echo "Building the project..."
npm run build

# Check if build was successful
if [ $? -eq 0 ]; then
  echo "Build successful! Deploying to Cloudflare Pages..."
  # Deploy to Cloudflare Pages
  # Note: Requires manual login via 'npx wrangler login' if not authenticated
  npx wrangler pages deploy dist --project-name=kieza-laundry
else
  echo "Build failed. Deployment aborted."
  exit 1
fi
