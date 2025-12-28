//
//  EmojiImageHelper.swift
//  FlushFrenzy
//
//  Created by Assistant on 8/4/25.
//

import SwiftUI

extension Image {
    /// Creates a SwiftUI Image from an emoji string, optionally with a background color.
    /// - Parameters:
    ///   - emoji: The emoji character(s) to render.
    ///   - fontSize: The font size used to render the emoji.
    ///   - background: The optional background color. Defaults to .clear.
    ///   - imageSize: Optional size for the resulting image. If nil, size is calculated from fontSize.
    /// - Returns: A SwiftUI Image.
    static func emoji(_ emoji: String, fontSize: CGFloat = 40, background: UIColor? = nil, imageSize: CGSize? = nil) -> Image {
        
        let font = UIFont.systemFont(ofSize: fontSize)
        let bgColor = background ?? .clear

        let attributes: [NSAttributedString.Key: Any] = [
            .font: font
        ]
        let attrString = NSAttributedString(string: emoji, attributes: attributes)
        
        let textSize = attrString.size()
        let size = imageSize ?? textSize
        
        let textRect = CGRect(
            x: (size.width / 2) - (textSize.width / 2),
            y: (size.height / 2) - (textSize.height / 2),
            width: textSize.width,
            height: textSize.height
        )
        
        let renderer = UIGraphicsImageRenderer(size: size)
        let uiImage = renderer.image { context in
            // Fill background
            bgColor.setFill()
            context.fill(CGRect(origin: .zero, size: size))

            // Draw emoji centered
            attrString.draw(in: textRect)
        }
        return Image(uiImage: uiImage)
    }
}



#Preview {
    Image.emoji("💩", fontSize: 100, background: .systemYellow, imageSize: CGSize(width: 300, height: 300))
}

#Preview {
    Image.emoji("💩")
        .resizable()
        .aspectRatio(contentMode: .fit)
        .background(.gray.opacity(0.2))
        .frame(width: 100, height: 100)
}
