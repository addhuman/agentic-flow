.PHONY: clean build publish install-dev version-show version-patch publish-patch help

# Default target
help:
	@echo "Available targets:"
	@echo "  clean        - Remove build artifacts"
	@echo "  build        - Build the package"
	@echo "  publish      - Build and publish to PyPI"
	@echo "  install-dev  - Install development dependencies"
	@echo "  version-show - Show current version"
	@echo "  version-patch - Bump patch version (0.1.0 → 0.1.1)"
	@echo "  publish-patch - Bump patch version and publish"
	@echo "  help         - Show this help message"

# Remove build artifacts
clean:
	@echo "🧹 Cleaning build artifacts..."
	rm -rf dist/
	rm -rf build/
	rm -rf src/*.egg-info/
	@echo "✅ Clean complete"

# Install development dependencies
install-dev:
	@echo "📦 Installing development dependencies..."
	uv add --dev build twine
	@echo "✅ Development dependencies installed"

# Build the package
build: clean
	@echo "🔨 Building package..."
	uv run python -m build
	@echo "✅ Package built successfully"

# Version management
version-show:
	@grep 'version = ' pyproject.toml | cut -d'"' -f2

version-patch:
	@current=$$(grep 'version = ' pyproject.toml | cut -d'"' -f2); \
	major=$$(echo $$current | cut -d. -f1); \
	minor=$$(echo $$current | cut -d. -f2); \
	patch=$$(echo $$current | cut -d. -f3); \
	new_patch=$$((patch + 1)); \
	new_version="$$major.$$minor.$$new_patch"; \
	sed -i '' "s/version = \"$$current\"/version = \"$$new_version\"/" pyproject.toml; \
	echo "✅ Version bumped from $$current to $$new_version"

# Publish to PyPI
publish: build
	@echo "🚀 Publishing to PyPI..."
	@if [ ! -f .env ]; then \
		echo "❌ Error: .env file not found"; \
		echo "   Please create .env with your PyPI token"; \
		exit 1; \
	fi
	@export TWINE_USERNAME=__token__ && \
	export TWINE_PASSWORD=$$(grep PYPI_API_TOKEN .env | cut -d'=' -f2) && \
	uv run python -m twine upload dist/* --verbose
	@echo "✅ Published successfully!"
	@echo "🌐 View at: https://pypi.org/project/agentic-flow/"

# Bump patch version and publish
publish-patch: version-patch publish