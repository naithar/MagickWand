import Foundation
import XCTest
@testable import MagickWand

class ImageWandTests: XCTestCase {
    
    override func setUp() {
        MagickWand.genesis()
    }
    
    override func tearDown() {
        MagickWand.terminus()
    }
    
    func testInitWithColor() {
        let imageWand = ImageWand(color: "red", size: MagickWand.Size(width: 40, height: 40))
        XCTAssertNotNil(imageWand, "`ImageWand` should have been created")
        XCTAssertNotNil(imageWand!.data, "`ImageWand` should have Data")
        
        XCTAssertEqual(imageWand?.size.width, 40, "Created `ImageWand` has wrong size")
        XCTAssertEqual(imageWand?.size.height, 40, "Created `ImageWand` has wrong size")
        XCTAssertEqual(imageWand?.size, MagickWand.Size(width: 40, height: 40), "Created `ImageWand` has wrong size")
    }
    
    func testInitWithData() {
        let data = open(file: "rect", ofType: "png")
        XCTAssertNotNil(data, "File should exist")
        let imageWand = ImageWand(data: data!)
        XCTAssertNotNil(imageWand, "`ImageWand` should have been created")
        XCTAssertNotNil(imageWand!.data, "`ImageWand` should have Data")
        
        XCTAssertEqual(imageWand?.size.width, 100, "Created `ImageWand` has wrong size")
        XCTAssertEqual(imageWand?.size.height, 50, "Created `ImageWand` has wrong size")
        XCTAssertEqual(imageWand?.size, MagickWand.Size(width: 100, height: 50), "Created `ImageWand` has wrong size")
        
        print(imageWand!.resolution)
    }
    
    static var allTests : [(String, (ImageWandTests) -> () throws -> Void)] {
        return [
            ("Image Wand - Init with color", testInitWithColor),
            ("Image Wand - Init with data", testInitWithData),
        ]
    }
}
