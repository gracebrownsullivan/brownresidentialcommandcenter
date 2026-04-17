#!/bin/bash

echo ""
echo "==============================================="
echo " Brown Residential Command Center - UPDATE"
echo "==============================================="
echo ""

echo "Building latest changes..."
npm run build

echo ""
echo "Deploying to live site..."
netlify deploy --prod --message="Grace updated workflows - $(date)"

echo ""
echo "==============================================="
echo " ✅ UPDATE COMPLETE!"
echo " Your team now has access to the latest version"
echo " at the same URL they always use."
echo "==============================================="
echo ""

read -p "Press enter to continue..."
