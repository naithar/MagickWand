if [[ "$TRAVIS_OS_NAME" == "osx" ]]; then
    echo ">> Starting coverage generation with OSX build"
    echo ">> uname $(uname), travis os $(TRAVIS_OS_NAME)"
    xcodebuild -scheme MagickWand -project MagickWand.xcodeproj  -sdk macosx -configuration Release -enableCodeCoverage YES test build test
    bash <(curl -s https://codecov.io/bash)
    echo ">> Finished coverage generation"
fi
