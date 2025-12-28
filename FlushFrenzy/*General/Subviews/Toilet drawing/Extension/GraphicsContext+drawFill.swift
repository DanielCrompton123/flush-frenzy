//
//  GraphicsContext+drawFill.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/4/25.
//

import SwiftUI

extension GraphicsContext {
    
    mutating func drawFill(_ fill: Fill,
                          in path: Path,
                          rect: CGRect? = nil) {
        
        let rect = rect ?? path.boundingRect
        
        switch fill.fillType {
        case .color:
            // MARK: Fill color
            
            self.fill(path, in: rect, with: .color(
                red: fill.fillColor!.red,
                green: fill.fillColor!.green,
                blue: fill.fillColor!.blue
            ))
            
        case .gradient:
            // MARK: Fill gradient
            let gradient = Gradient(colors: fill.gradientColors!.map(\.swiftUI))
            
            self.fill(path, in: rect, with: .linearGradient(
                gradient,
                startPoint: CGPoint(x: 0, y: rect.minY),
                endPoint: CGPoint(x: 0, y: rect.maxY)
            ))
            
        case .image:
            // MARK: Fill image
            
            // create the image to draw
            guard let uiImage = UIImage(data: fill.imageData!) else {
                print("[GraphicsContext.drawFill]: Cannot create UIImage from seat image data")
                return
            }
            let image = Image(uiImage: uiImage)
            
            // New path for the image to be fit in
            let newPath = path.fittingInside(rect)
            
            // Scale the image down or up to fit the new path
            let scaleFactor = max(
                newPath.boundingRect.width / uiImage.size.width,
                newPath.boundingRect.height / uiImage.size.height
            )
            let scaledImgSize = CGSize(
                width: uiImage.size.width * scaleFactor,
                height: uiImage.size.height * scaleFactor
            )
            
            let imgRect = CGRect(
                origin: CGPoint(
                    x: newPath.boundingRect.midX - (scaledImgSize.width / 2),
                    y: newPath.boundingRect.midY - (scaledImgSize.height / 2)
                ),
                size: scaledImgSize
            )
            
            // MAKE SURE to use drawLayer that is like saveGState, and RELEASES the clip after ending
            self.drawLayer { context in
                // Clip to the seat
                context.clip(to: newPath)
                context.draw(image, in: imgRect)
            }
            
        case .emoji:
            // MARK: Emoji fill
            
            // First draw background color
            drawFill(
                .init(color: fill.emoji!.background),
                in: path,
                rect: rect
            )
            
            // Now draw the grid of emojis
            self.fill(
                path,
                in: rect,
                with: .tiledImage(
                    .emoji(
                        fill.emoji!.emoji,
                        fontSize: 35,
                        imageSize: CGSize(width: 50, height: 50)
                    )
                )
            )
            
        }
    }

}
