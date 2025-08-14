//
//  CustomButton.swift
//  DevLetics
//
//  Created by Gcorpss on 30/06/2025.
//

import SwiftUI

struct CustomButton: View {
    var text: String
    var colorBack: Color
    var colorText: Color
    
    
    var body: some View {
        
        ZStack {
            
            RoundedRectangle(cornerRadius: 15)
                .frame(width: 150,height:50)
                .foregroundColor(colorBack)
                .shadow(radius:5)
                .padding(.bottom,30)
            
            
            Text(text)
                .padding(1)
                .fontWeight(.semibold)
                .foregroundColor(colorText)
                .padding(.bottom,30)
        }
    }
}

#Preview {
    CustomButton(
        text: "Button",
        colorBack: .orangeApp,
        colorText: .orangeVif
    )
}
