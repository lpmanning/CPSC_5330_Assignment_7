//
//  SwiftAlbum.swift
//  TaylorSwiftAlbums
//
//  Created by Lia Manning on 2/22/26.
//

import Foundation

struct SwiftAlbum {
    var title: String
    var year: String
    var emoji: String
    var desc: String
    
    init(_ title: String, _ year: String, _ emoji: String, _ desc: String) {
        self.title = title
        self.year = year
        self.emoji = emoji
        self.desc = desc
    }
}
