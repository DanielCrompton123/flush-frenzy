//
//  ToiletView.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 7/2/25.
//

import SwiftUI

// Display either a custom toilet or the default toilet image
struct ToiletView: View {
    let toilet: CustomToilet?
    
    private let toiletImgID = "toiletImage"
    
    var body: some View {
        
        Group {
            // MARK: Toilet canvas
            if let toilet {
                toiletCanvas(toilet)
                    .aspectRatio(toiletAspectRatio, contentMode: .fit)
            }
            
            // MARK: Default toilet
            else {
                Image(.toilet)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
            }
        }
        
    }
    
    private var toiletAspectRatio: CGFloat {
        let s = UIImage(named: "Toilet")?.size ?? .init(width: 1, height: 1)
        return s.width / s.height
    }
    
    
    @ViewBuilder private func toiletCanvas(_ toilet: CustomToilet) -> some View {
        Canvas(opaque: false) { context, size in
            
            // Resolve the toilet image
            guard let toiletImg = context.resolveSymbol(id: toiletImgID) else {
                print("[GraphicsContext.drawFill]: Cannot find toilet image in context symbols")
                return
            }
            
            // MARK: Draw toilet in canvas
            let imgPos = CGPoint(
                x: (size.width / 2) - (toiletImg.size.width / 2),
                y: (size.height / 2) - (toiletImg.size.height / 2)
            )
            let imgRect = CGRect(origin: imgPos, size: toiletImg.size)
            context.draw(toiletImg, in: imgRect)
            
            // MARK: Draw cistern and seat
            // Make sure LAYER ORDER is preserved - seat on top (so seat last)
            drawCistern(
                with: toilet.cisternFill,
                using: &context,
                toiletRect: imgRect
            )
            drawSeat(
                with: toilet.seatFill,
                using: &context,
                toiletRect: imgRect
            )
            
        } symbols: {
            
            // MARK: Symbols - Toilet image
            Image(.toilet)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .tag(toiletImgID)
        }
        
    }
    
    
    private func drawSeat(with fill: Fill, using context: inout GraphicsContext, toiletRect: CGRect) {
        // Firstly get the path for the seat shape.
        // This will be filled and placed over the existing seat.
        
        // Get the scale factor between the current toilet size and the default toilet rect
        let toiletScale = toiletScaleFactor(toiletRect)
        
        let seatRect = CGRect(
            x: 0 * toiletScale + toiletRect.minX,
            y: 176.2 * toiletScale + toiletRect.minY,
            width: 296.7 * toiletScale,
            height: 112.7 * toiletScale
        )
        
        context.drawFill(fill, in: Self.seatPath, rect: seatRect)
        
        // Now draw the outer rim as the shadow
        context.fill(
            Self.seatShadowPath,
            in: seatRect,
            with: .style(Self.seatShadowGradient)
        )
        
    }
    
    
    private func drawCistern(with fill: Fill, using context: inout GraphicsContext, toiletRect: CGRect) {
        
        // Firstly get the path for the main cistern shape.
        // This will be filled and placed over the existing cistern and its shadows / highlights.
        
        // Get the scale factor between the current toilet size and the default toilet rect
        let toiletScale = toiletScaleFactor(toiletRect)
        
        // MARK: Draw the cistern main shape
        let cisternMainRect = CGRect(
            x: 6.4 * toiletScale + toiletRect.minX,
            y: 34.2 * toiletScale + toiletRect.minY,
            width: 284 * toiletScale,
            height: 146.9 * toiletScale
        )
        
        context.drawFill(fill, in: Self.cisternMainPath, rect: cisternMainRect)
        print("[ToiletView.drawCistern]: fill = \(fill)")
        
        // MARK: Draw shadow
        let cisternShadow1Rect = CGRect(
            x: 6.4 * toiletScale + toiletRect.minX,
            y: 34.2 * toiletScale + toiletRect.minY,
            width: 284 * toiletScale,
            height: 146.9 * toiletScale
        )
        
        // Use drawLayer with blend modes, so the rese of the operations after this are not in the same blend mode
        context.drawLayer { ctx in
            ctx.blendMode = .darken
            ctx.fill(
                Self.cisternShadow1Path,
                in: cisternShadow1Rect,
                with: .color(Self.cisternShadow1Color)
            )
        }
        
        
        // MARK: Draw highlight
        let cisternHighlight1Rect = CGRect(
            x: 102.8 * toiletScale + toiletRect.minX,
            y: 34.2 * toiletScale + toiletRect.minY,
            width: 187.5 * toiletScale,
            height: 83.1 * toiletScale
        )
        
        context.drawLayer { ctx in
            ctx.blendMode = .lighten
            ctx.fill(
                Self.cisternHighlight1Path,
                in: cisternHighlight1Rect,
                with: .color(Self.cisternHighlight1Color)
            )
        }
        
    }
    
    
    private func toiletScaleFactor(_ toiletRect: CGRect) -> CGFloat {
        min(
            toiletRect.width / 296.7,
            toiletRect.height / 500
        )
    }
    
    
    // MARK: Conevrt to image
    
    func convertToImage(frame: CGSize) -> UIImage? {
        
        let renderer = ImageRenderer(content: self.frame(width: frame.width, height: frame.height))
        
        guard let uiImage = renderer.uiImage else {
            print("[ToiletView.convertToImage]: Cannot get UIImage from image renderer")
            TelemetrySignal.convertToImageNoUIImage()
            return nil
        }
        
        return uiImage
    }
    
    func convertToPNG(frame: CGSize) -> Data? {
        guard let uiImage = convertToImage(frame: frame) else {
            print("[ToiletView.convertToPNG]: Result of convertToImage was nil so cannot get PNG data")
            return nil
        }
        
        guard let png = uiImage.pngData() else {
            print("[ToiletView.convertToPNG]: PNG data from UIImage was nil")
            TelemetrySignal.convertToPNGNoPNGData()
            return nil
        }
        
        return png
    }
}


//MARK: - Previews

#Preview("Nil") {
    ToiletView(toilet: nil)
}

#Preview("Default") {
    ToiletView(toilet: CustomToilet(
        seatFill: .init(color: Fill.defaultFill),
        cisternFill: .init(color: CodableColor(from: .purple))
    ))
}

#Preview("Gradient") {
    ToiletView(toilet: CustomToilet(
        seatFill: .init(gradient: Fill.defaultGradient),
        cisternFill: .init(gradient: [CodableColor(from: .yellow), CodableColor(from: .pink), CodableColor(from: .purple)])
    ))
}

#Preview("Image") {
    ToiletView(toilet: CustomToilet(
        seatFill: .init(image: Fill.defaultImage!),
        cisternFill: .init(image: Fill.defaultImage!)
    ))
}

#Preview("Emoji") {
    ToiletView(toilet: CustomToilet(
        seatFill: .init(emoji: Fill.defaultEmoji),
        cisternFill: Fill(emoji: .init(emoji: "✨", background: CodableColor(from: .yellow)))
    ))
}

#Preview("Scaled") {
    VStack {
        Text("Toilet!")
            .font(.largeTitle)
        ToiletView(toilet: CustomToilet(
            seatFill: .init(emoji: Fill.defaultEmoji),
            cisternFill: Fill(emoji: .init(emoji: "✨", background: CodableColor(from: .yellow)))
        ))
        .frame(width: 200, height: 200)
    }
}
