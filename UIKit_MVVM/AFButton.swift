import SwiftUI


struct AFButton: View {
    
    var title: String
    
    var body: some View {
        Text(title)
            .frame(width: 250, height: 80)
            .font(.title2)
            .fontWeight(.semibold)
            .foregroundStyle(.white)
            .background(.blue)
            .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}
