// Dessine l'icône de mSTAGRAM (1024 px) : carré arrondi en aplat rose, iPhone blanc et objectif. swift make_icon.swift icon_1024.png
import AppKit

let out = CommandLine.arguments.count > 1 ? CommandLine.arguments[1] : "icon_1024.png"
let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: 1024, pixelsHigh: 1024, bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false,
                           colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
NSGraphicsContext.saveGraphicsState()
NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
let ctx = NSGraphicsContext.current!.cgContext
ctx.translateBy(x: 0, y: 1024); ctx.scaleBy(x: 1, y: -1)   // origine en haut à gauche

func color(_ h: UInt32) -> CGColor { CGColor(srgbRed: CGFloat((h >> 16) & 255) / 255, green: CGFloat((h >> 8) & 255) / 255, blue: CGFloat(h & 255) / 255, alpha: 1) }
func fill(_ r: CGRect, _ radius: CGFloat, _ h: UInt32) {
    ctx.addPath(CGPath(roundedRect: r, cornerWidth: radius, cornerHeight: radius, transform: nil)); ctx.setFillColor(color(h)); ctx.fillPath()
}
fill(CGRect(x: 100, y: 100, width: 824, height: 824), 185, 0xd62976)
fill(CGRect(x: 362, y: 252, width: 300, height: 522), 78, 0xffffff)        // corps de l'iPhone
fill(CGRect(x: 392, y: 282, width: 240, height: 462), 50, 0x86195a)        // écran
fill(CGRect(x: 465, y: 278, width: 94, height: 22), 11, 0xffffff)          // encoche
fill(CGRect(x: 453, y: 716, width: 118, height: 13), 6.5, 0xffffff)        // barre d'accueil
ctx.setStrokeColor(color(0xffffff)); ctx.setLineWidth(28)
ctx.strokeEllipse(in: CGRect(x: 512 - 64, y: 520 - 64, width: 128, height: 128))
ctx.setFillColor(color(0xffffff)); ctx.fillEllipse(in: CGRect(x: 580, y: 445, width: 30, height: 30))
NSGraphicsContext.restoreGraphicsState()
try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: out))
