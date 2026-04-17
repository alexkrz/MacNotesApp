//
//  ContentView.swift
//  MacNotesApp
//
//  Created by Alexander Kurz on 16.04.26.
//

import SwiftUI

struct ContentView: View {
    @State private var notes: [Note] = [
        Note(title: "Welcome", body: "Start writing notes here!")
    ]
    @State private var selectedNote: Note?
    
    var body: some View {
        NavigationSplitView{
            List(selection: $selectedNote){
                ForEach(notes){ note in
                    Text(note.title)
                        .tag(note)
                        .contextMenu {
                            Button(role: .destructive) {
                                deleteNote(note)
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                }
                .onDelete(perform: deleteNotes)
            }
            .navigationTitle("My Notes")
            .listStyle(.sidebar)
            .frame(minWidth: 200)
            .onDeleteCommand {
                if let selectedNote {
                    deleteNote(selectedNote)
                }
            }
            .toolbar {
                Button{
                    let newNote = Note(title: "Untitled", body: "")
                    notes.append(newNote)
                    selectedNote = newNote
                } label: {
                    Image(systemName: "plus")
                }
            }
        } detail:
        {
            if let note = selectedNote {
                NoteDetailView(note: binding(for: note))
            } else {
                Text("Select a note")
                    .foregroundStyle(.secondary)
            }
        }
    }
    private func deleteNote(_ note: Note) {
        guard let index = notes.firstIndex(where: { $0.id == note.id }) else { return }
        notes.remove(at: index)

        if selectedNote?.id == note.id {
            selectedNote = nil
        }
    }

    private func deleteNotes(at offsets: IndexSet) {
        let notesToDelete = offsets.map { notes[$0] }
        for note in notesToDelete {
            deleteNote(note)
        }
    }

    private func binding(for note: Note) -> Binding<Note> {
        guard let index = notes.firstIndex(where: {$0.id == note.id}) else {
            fatalError("Note not found")
        }
        return $notes[index]
    }
}

#Preview {
    ContentView()
}
