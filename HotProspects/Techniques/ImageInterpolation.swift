//
//  ImageInterpolation.swift
//  HotProspects
//
//  Created by Purnaman Rai (College) on 28/04/2026.
//

import SwiftUI

struct ImageInterpolation: View {
    var body: some View {
        Image(.example)
            .interpolation(.none) // 4. When you want to keep those crisp, sharp edges—especially for pixel art or QR codes—you need to tell SwiftUI to stop trying to be "helpful." We do this by setting the interpolation to .none.
            .resizable()  // 1. Without this, the image stays its original size (66x92 pixels). This tells SwiftUI, "You are allowed to change my size."
            .scaledToFit()
            .background(.black)

        // 2. When you take a small image and stretch it to fill a large screen, SwiftUI has to "invent" new pixels to fill the gaps. By default, it uses interpolation, which is a fancy way of saying it blends the existing pixels together to create a smooth transition. iOS sees that the image is being stretched. It looks at a red pixel next to a white pixel and decides to draw a few "pinkish" pixels in between to hide the jump.
        
        // 3. For high-resolution photos of people or landscapes, this is exactly what you want. It prevents the image from looking "blocky." iOS does this so well that we usually don't even notice it's happening.
    }
}

#Preview {
    ImageInterpolation()
}
