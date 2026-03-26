#!/bin/bash
# Launch all 3 AIs with solar project context

PROJECT="/mnt/c/Users/raybo/rayssolarsetup"

echo "========================================="
echo "  Ray's Van Solar AI Assistant Launcher"
echo "========================================="
echo ""
echo "Starting all AI assistants with solar context..."
echo ""

# Create custom Ollama model with context
echo "Setting up Ollama solar model..."
cd "$PROJECT" && ollama create raysolar -f Modelfile 2>/dev/null
echo "Done."
echo ""

echo "Open 3 terminal tabs and run:"
echo ""
echo "  [Claude]  cd $PROJECT && claude"
echo "  [Gemini]  cd $PROJECT && gemini"
echo "  [Ollama]  ollama run raysolar"
echo ""
echo "All 3 will have your full solar system context loaded."
