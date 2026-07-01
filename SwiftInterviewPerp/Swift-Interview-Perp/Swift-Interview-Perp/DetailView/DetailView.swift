import SwiftUI

struct DetailView: View {
    
    let id: Int
    @State private var viewModel: CombineDetailViewModel
    @State private var scrollOffset: CGFloat = 0
    @State private var questionCardHeight: CGFloat = 0
    
    init(id: Int, route: AppRoutes) {
        self.id = id
        self.viewModel = .init(route: route)
    }
    
    var body: some View {
        ZStack(alignment: .top) {
            
            
            // ── Decorative bubbles ─────────────────────────────
            bubbleView()
                .offset(x: 20, y: -20)
                .ignoresSafeArea()
            
            bubbleView(left: true, size: 120, visiblity: 0.08)
                .offset(x: -20, y: 141)
            
            
            // ── Question card — animates on scroll ────────────
            let progress = min(max(-scrollOffset / 150, 0), 1)
            
            QuestionCardView(item: viewModel.question)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 24)
                .padding(.top, 90)
                .offset(y: -progress * 50)
                .scaleEffect(1 - progress * 0.12, anchor: .top)
                .rotation3DEffect(
                    .degrees(progress * 8),
                    axis: (x: 1, y: 0, z: 0),
                    anchor: .top,
                    perspective: 0.4
                )
                .opacity(1.0 - progress * 0.55)
                .blur(radius: progress * 4)
                .animation(
                    .interactiveSpring(response: 0.35, dampingFraction: 0.7),
                    value: scrollOffset
                )
                .overlay(
                    GeometryReader { geo in
                        Color.clear
                            .onAppear {
                                questionCardHeight = geo.size.height
                            }
                            .onChange(of: geo.size.height) { _, newValue in
                                withAnimation(.smooth) {
                                    questionCardHeight = newValue
                                }
                                
                            }
                    }
                )
            
            
            // ── Answer scroll content ──────────────────────────
            ScrollView {
                VStack(spacing: 10) {
                    AnswerCardView(answer: viewModel.question?.content.answer ?? "")
                    if viewModel.question?.content.hasCodeSnippet ?? false {
                        CodeBlock(code: viewModel.question?.content.realWorldExample ?? "", tips: viewModel.question?.content.interviewTip ?? "")
                    }
                    
                    KeyPointsView(points: viewModel.question?.content.keyPoints ?? [])
                }
                .padding(.top, questionCardHeight + 30)
                .padding(.horizontal, 15)
                .padding(.bottom, 62)
                .overlay(
                    GeometryReader { geo in
                        Color.clear
                            .preference(key: ScrollOffsetKey.self,
                                        value: geo.frame(in: .named("scroll")).minY)
                    }
                )
            }
            .scrollIndicators(.hidden)
            .coordinateSpace(name: "scroll")
            .scrollBounceBehavior(.automatic)
            // ── Navigation header ──────────────────────────────
            VStack {
                DetailHeader()
                Spacer()
                HStack(spacing: 10) {
                    Button {
                        Task {
                            let id = viewModel.question?.navigation.previousID
                            await viewModel.fetchDetail(for: id ?? 0)
                        }
                    } label: {
                        Text("Previous")
                            .frame(maxWidth: .infinity)
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundStyle(.black)
                            .padding(.vertical, 10)
                            .background(.white.opacity(0.8))
                            .cornerRadius(20)
                            .shadow(radius: 5)
                        
                    }
                    Button {
                        Task {
                            let id = viewModel.question?.navigation.nextID
                            await viewModel.fetchDetail(for: id ?? 0)
                        }
                    } label: {
                        Text("Next")
                            .frame(maxWidth: .infinity)
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundStyle(.white)
                            .padding(.vertical, 10)
                            .background(viewModel.question?.tint ?? .selected)
                            .cornerRadius(20)
                            .shadow(radius: 5)
                    }
                }
                .padding(.horizontal, 15)
                
            }
            
        }
        .onPreferenceChange(ScrollOffsetKey.self) { value in
            scrollOffset = value
        }
        
        .task { await viewModel.fetchDetail(for: id)}
        .background(viewModel.question?.tint ?? .clear)
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .navigationBar)
    }
    
    
    fileprivate func bubbleView(left: Bool = false,
                                size: CGFloat = 180,
                                visiblity: CGFloat = 0.15) -> some View {
        return HStack {
            if !left { Spacer() }
            Circle()
                .fill(Color.white.opacity(visiblity))
                .frame(width: size, height: size)
            if left { Spacer() }
        }
    }
    
}

// ── Preference Key (CGFloat-based) ────────────────────────────
struct ScrollOffsetKey: PreferenceKey {
    static var defaultValue: CGFloat = 0
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = nextValue()
    }
}

// ── Preview ────────────────────────────────────────────────────
#Preview {
    NavigationStack {
        DetailView(id: 1, route: .combine)
    }
}

