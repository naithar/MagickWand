if [[ "$TRAVIS_OS_NAME" == "osx" ]]; then
    xcodebuild -scheme MagickWand -project MagickWand.xcodeproj  -sdk macosx -configuration Release -enableCodeCoverage YES test build test
    bash <(curl -s https://codecov.io/bash)
fi
