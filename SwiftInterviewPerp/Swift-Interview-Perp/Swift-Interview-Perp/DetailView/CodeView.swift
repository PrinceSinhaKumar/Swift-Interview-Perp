//
//  CodeView.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 29/06/26.
//

import SwiftUI
import Splash

struct CodeView: UIViewRepresentable {
    let code: String
    
    func makeUIView(context: Context) -> UITextView {
        let textView = UITextView()
        textView.isEditable = false
        textView.isScrollEnabled = false
        textView.backgroundColor = .clear
        return textView
    }
    
    func updateUIView(_ uiView: UITextView, context: Context) {
        let highlighter = SyntaxHighlighter(format: AttributedStringOutputFormat(theme: .midnight(withFont: Font(size: 14))))
        uiView.attributedText = highlighter.highlight(code)
    }
}

struct CodeBlock: View {
    let code: String
    let tips: String
    var body: some View {
        VStack(spacing: 0) {
            ScrollView(.horizontal, showsIndicators: false) {
                CodeView(code: code)
            }
            HStack(alignment: .top) {
                Text("Tips: ")
                    .font(.system(size: 12, weight: .regular))
                    .foregroundStyle(.red)
                Text(tips)
                    .font(.system(size: 12, weight: .regular))
                    .foregroundStyle(.yellow)
            }
            
        }
        .padding(12)
        .background(Color.black)
        .cornerRadius(12)
    }
}


#Preview {
    CodeBlock(code: "", tips: "")
}
