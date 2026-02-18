//
//  SelectSportFooterView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 05/12/2025.
//

import SwiftUI

struct SportSelectionView: View {
    var geo: GeometryProxy
    
    @State private var sportsByCategory: [(title: String, sports: [sportOnboard])] = []
    
    @State private var selectedIDs: Set<Int> = [] {
        didSet {
            let arr = Array(selectedIDs).sorted()
            print("Selected IDs:", arr)
        }
    }
    
    @ObservedObject var router: AppRouterViewModel

    
    private let columns: [GridItem] = Array(repeating: GridItem(.flexible(minimum: 20, maximum: 100)), count: 4)
    
    var body: some View {
        VStack {
            List {
                ForEach(sportsByCategory, id: \.title) { category in
                    Section(header: headerView(title: category.title)) {
                        LazyVGrid(columns: columns) {
                            ForEach(category.sports, id: \.id) { sport in
                                sportCell(for: sport)
                                    .onTapGesture {
                                        toggleSelection(for: sport.id)
                                    }
                            }
                        }
                        .listRowInsets(EdgeInsets())
                        .listRowSeparatorTint(Color(.white))
                    }
                }
            }
            .listStyle(PlainListStyle())
            .onAppear(perform: loadMock)

            
            Button {
                router.pushIntro(.setLocation)

            } label: {
                Text("Done")
                    .defultButton(geo: geo, isButtonEnabled: false, widthP: 1.2)
            }
            .padding(.bottom)
            
            
        }
    }
    
    // MARK: - Components
    
    private func headerView(title: String) -> some View {
        VStack(spacing: 10) {
            HStack {
                Text(title)
                    .font(.title3.bold())
                Spacer()
            }
            .padding(.horizontal)
            
            Color(Color(.systemGray4))
                .frame(height: 1)
                .padding(.horizontal)
            
        }
        .background(Color.white)

        
        
    }
    
    private func sportCell(for sport: sportOnboard) -> some View {
        VStack(spacing: 5) {
            Image(sport.imageUrl ?? "placeholder")
                .resizable()
                .frame(width: 50, height: 50)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(borderColor(for: sport.id), lineWidth: selectedIDs.contains(sport.id) ? 2 : 0)
                        .frame(width: 50, height: 50)
                    
                )
            Text(sport.name)
                .font(.footnote)
                .lineLimit(2)
                .multilineTextAlignment(.center)
        }
    }
    
    private func borderColor(for id: Int) -> Color {
        selectedIDs.contains(id) ? Color(hex: "#00784A") : Color.gray.opacity(0.4)
    }
    
    private func toggleSelection(for id: Int) {
        if selectedIDs.contains(id) {
            selectedIDs.remove(id)
        } else {
            selectedIDs.insert(id)
        }
    }
    
    
    
    private func loadMock() {
        fetchMockSportsData { sportsCategory in
            guard let sportsCategory = sportsCategory else { return }
            
            // Use categoryOrder if present, otherwise fall back to JSON insertion order
            if let order = sportsCategory.categoryOrder, !order.isEmpty {
                // build (key, value) pairs following categoryOrder, ignoring missing keys
                let ordered = order.compactMap { key -> (String, [sportOnboard])? in
                    guard let arr = sportsCategory.response[key] else { return nil }
                    return (key, arr)
                }
                self.sportsByCategory = ordered.map { (title: $0.0, sports: $0.1) }
            } else {
                // fallback: try to preserve JSON insertion order via JSONSerialization keys; otherwise alphabetical
                if let extractedOrder = extractKeyOrderFromJSON(mockSportsJSON),
                   !extractedOrder.isEmpty {
                    let ordered = extractedOrder.compactMap { key -> (String, [sportOnboard])? in
                        guard let arr = sportsCategory.response[key] else { return nil }
                        return (key, arr)
                    }
                    self.sportsByCategory = ordered.map { (title: $0.0, sports: $0.1) }
                } else {
                    // alphabetical fallback
                    self.sportsByCategory = sportsCategory.response
                        .sorted { $0.key < $1.key }
                        .map { (title: $0.key, sports: $0.value) }
                }
            }
        }
    }
    
    // decode SportsCategory from mock JSON string
    private func fetchMockSportsData(completion: @escaping (SportsCategory?) -> Void) {
        let data = mockSportsJSON.data(using: .utf8)!
        do {
            let decoded = try JSONDecoder().decode(SportsCategory.self, from: data)
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) {
                completion(decoded)
            }
        } catch {
            print("Mock JSON decode error:", error)
            completion(nil)
        }
    }
    
    // helper to attempt extracting insertion-order keys from the JSON string
    private func extractKeyOrderFromJSON(_ jsonString: String) -> [String]? {
        guard let data = jsonString.data(using: .utf8) else { return nil }
        guard
            let top = try? JSONSerialization.jsonObject(with: data, options: []) as? [String: Any],
            let responseAny = top["response"] as? [String: Any]
        else { return nil }
        return Array(responseAny.keys)
    }
}



// MARK: - Models


struct SportsCategory: Decodable {
    let categoryOrder: [String]?
    let response: [String: [sportOnboard]]
}

struct sportOnboard: Codable {
    var id: Int
    var imageUrl: String?
    var name: String
    var priority: Int
}

// MARK: - Mock JSON (fixed)

let mockSportsJSON = """
{
  "categoryOrder": ["Team Sports", "Racquet Sports", "Fitness", "Recreation"],
  "response": {
    "Team Sports": [
      { "id": 1, "imageUrl": "football", "name": "Football", "priority": 1 },
      { "id": 2, "imageUrl": "basketball", "name": "Basketball", "priority": 2 },
      { "id": 3, "imageUrl": "handball", "name": "Handball", "priority": 3 },
      { "id": 4, "imageUrl": "volleyball", "name": "Volleyball", "priority": 4 }
    ],

    "Racquet Sports": [
      { "id": 5, "imageUrl": "tennis", "name": "Tennis", "priority": 1 },
      { "id": 6, "imageUrl": "squash", "name": "Squash", "priority": 2 },
      { "id": 7, "imageUrl": "padel", "name": "Padel", "priority": 3 }
    ],

    "Fitness": [
      { "id": 8, "imageUrl": "yoga", "name": "Yoga", "priority": 1 },
      { "id": 9, "imageUrl": "football", "name": "Crossfit", "priority": 2 },
      { "id": 10, "imageUrl": "football", "name": "Pilates", "priority": 3 },
      { "id": 11, "imageUrl": "football", "name": "HIIT", "priority": 4 },
      { "id": 21, "imageUrl": "football", "name": "HIIT", "priority": 4 },
      { "id": 22, "imageUrl": "football", "name": "HIIT", "priority": 4 },
      { "id": 23, "imageUrl": "football", "name": "HIIT", "priority": 4 },

    ],

    "Recreation": [
      { "id": 12, "imageUrl": "bowling", "name": "Bowling", "priority": 1 },
      { "id": 13, "imageUrl": "football", "name": "Skating", "priority": 2 },
      { "id": 14, "imageUrl": "football", "name": "Hiking", "priority": 3 },
      { "id": 15, "imageUrl": "football", "name": "Table Games", "priority": 4 },
      { "id": 16, "imageUrl": "football", "name": "Frisbee", "priority": 5 },
      { "id": 17, "imageUrl": "football", "name": "Frisbee", "priority": 6 },
      { "id": 18, "imageUrl": "football", "name": "Frisbee", "priority": 7 },
      { "id": 19, "imageUrl": "football", "name": "Frisbee", "priority": 8 },
      { "id": 20, "imageUrl": "football", "name": "Frisbee", "priority": 9 },

    ]
  }
}
"""

//#Preview {
//    GeometryReader { geo in
//        SportSelectionView(geo: geo)
//    }
//}
