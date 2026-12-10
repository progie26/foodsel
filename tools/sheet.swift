// 把 art/cut/d*.png 排成一张检查图（深色底，便于看抠图边缘）
import Foundation
import CoreGraphics
import ImageIO
import UniformTypeIdentifiers
let dir = CommandLine.arguments[1], out = CommandLine.arguments[2]
let from = Int(CommandLine.arguments[3])!, to = Int(CommandLine.arguments[4])!
let cols = 8, cell = 220
let ids = Array(from...to)
let rows = (ids.count + cols - 1) / cols
let ctx = CGContext(data: nil, width: cols*cell, height: rows*cell, bitsPerComponent: 8, bytesPerRow: 0,
  space: CGColorSpaceCreateDeviceRGB(), bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
ctx.setFillColor(CGColor(red: 0.2, green: 0.25, blue: 0.3, alpha: 1)); ctx.fill(CGRect(x: 0, y: 0, width: cols*cell, height: rows*cell))
for (n, id) in ids.enumerated() {
  let url = URL(fileURLWithPath: "\(dir)/d\(id).png")
  guard let src = CGImageSourceCreateWithURL(url as CFURL, nil), let img = CGImageSourceCreateImageAtIndex(src, 0, nil) else { continue }
  let s = Double(cell-16) / Double(max(img.width, img.height))
  let w = Double(img.width)*s, h = Double(img.height)*s
  let x = Double((n % cols)*cell) + (Double(cell)-w)/2, y = Double((rows-1-n/cols)*cell) + (Double(cell)-h)/2
  ctx.draw(img, in: CGRect(x: x, y: y, width: w, height: h))
}
let d = CGImageDestinationCreateWithURL(URL(fileURLWithPath: out) as CFURL, UTType.jpeg.identifier as CFString, 1, nil)!
CGImageDestinationAddImage(d, ctx.makeImage()!, nil); CGImageDestinationFinalize(d)
