//
//  ContentView.swift
//  MacNotesApp
//
//  Created by Alexander Kurz on 16.04.26.
//

import SwiftUI

struct ContentView: View {
    @State private var notes: [Note] = [
        Note(title: "Welcome", boday: "Start writing notes here!")
    ]
    @State private var selectedNote: Note?
    
    var body: some View {
        NavigationSplitView{
            List(selection: $selectedNote){
                ForEach(notes){ note in
                    Text(note.title)
                }
            }
            .navigationTitle("My Notes")
            .listStyle(.sidebar)
            .frame(minWidth: 200)
        } detail:
        {
            
        }
    }
}

#Preview {
    ContentView()
}
