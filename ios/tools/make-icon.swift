import CoreGraphics
import ImageIO
import UniformTypeIdentifiers
import Foundation
let n = 1024
let cs = CGColorSpace(name: CGColorSpace.sRGB)!
let c = CGContext(data: nil, width: n, height: n, bitsPerComponent: 8, bytesPerRow: 0, space: cs, bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue)!
func col(_ h: UInt32) -> CGColor { CGColor(srgbRed: CGFloat((h >> 16) & 255)/255, green: CGFloat((h >> 8) & 255)/255, blue: CGFloat(h & 255)/255, alpha: 1) }
// sky (CG origin is bottom-left)
let sky = CGGradient(colorsSpace: cs, colors: [col(0xF6E7C8), col(0xF2C98F)] as CFArray, locations: [0, 1])!
c.drawLinearGradient(sky, start: CGPoint(x: 0, y: 1024), end: CGPoint(x: 0, y: 380), options: [.drawsAfterEndLocation])
// sun
c.setFillColor(col(0xE0703A)); c.fillEllipse(in: CGRect(x: 600, y: 600, width: 250, height: 250))
// far hill
c.setFillColor(col(0x8FAF7E))
c.move(to: CGPoint(x: 0, y: 470)); c.addCurve(to: CGPoint(x: 1024, y: 520), control1: CGPoint(x: 300, y: 640), control2: CGPoint(x: 700, y: 420))
c.addLine(to: CGPoint(x: 1024, y: 0)); c.addLine(to: CGPoint(x: 0, y: 0)); c.fillPath()
// near hill
c.setFillColor(col(0x4E7D5B))
c.move(to: CGPoint(x: 0, y: 330)); c.addCurve(to: CGPoint(x: 1024, y: 280), control1: CGPoint(x: 380, y: 420), control2: CGPoint(x: 720, y: 220))
c.addLine(to: CGPoint(x: 1024, y: 0)); c.addLine(to: CGPoint(x: 0, y: 0)); c.fillPath()
// winding lane: wide at the bottom, narrowing to the horizon
c.setFillColor(col(0xF7EBD3))
c.move(to: CGPoint(x: 250, y: 0))
c.addCurve(to: CGPoint(x: 470, y: 500), control1: CGPoint(x: 330, y: 220), control2: CGPoint(x: 700, y: 330))
c.addLine(to: CGPoint(x: 505, y: 500))
c.addCurve(to: CGPoint(x: 760, y: 0), control1: CGPoint(x: 900, y: 340), control2: CGPoint(x: 600, y: 210))
c.closePath(); c.fillPath()
// small trees
for (x, y, r) in [(170.0, 380.0, 60.0), (860.0, 360.0, 52.0), (120.0, 230.0, 40.0)] {
  c.setFillColor(col(0x6B4A2B)); c.fill(CGRect(x: x - 8, y: y - r - 40, width: 16, height: 60))
  c.setFillColor(col(0x2F5E40)); c.fillEllipse(in: CGRect(x: x - r, y: y - r, width: r * 2, height: r * 2))
}
let img = c.makeImage()!
let url = URL(fileURLWithPath: CommandLine.arguments[1])
let d = CGImageDestinationCreateWithURL(url as CFURL, UTType.png.identifier as CFString, 1, nil)!
CGImageDestinationAddImage(d, img, nil); CGImageDestinationFinalize(d)
print("icon ok")
