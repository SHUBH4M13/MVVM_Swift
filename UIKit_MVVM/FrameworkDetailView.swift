//
//  FrameworkDetailView.swift
//  UIKit_MVVM
//
//  Created by Shubham Karna on 14/12/26.
//

import SwiftUI

struct FrameworkDetailView: View {
    
    @State private var isShowingSafari = false
    
    var framework: Framework
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack{
            
            HStack{
                Spacer()
                
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "xmark")
                        .frame(width: 44 , height: 44)
                        .foregroundStyle(Color(.label))
                        .imageScale(.large)
                }
                
            }.padding()
            
            Spacer()
            
            FrameworkTitleView(framework: framework)
            
            
            
            Text(framework.description)
                .font(.body)
                .fontWeight(.medium)
                .foregroundStyle(.white)
                .padding()
            
            Spacer()
            
            Button {
                isShowingSafari = true
            } label: {
                AFButton(title: "Read More")
            }
            .sheet(isPresented: $isShowingSafari) {
                if let url = URL(string: framework.urlString) {
                    SafariView(url: url)
                        .ignoresSafeArea()
                }
            }
        }
    }
}
