//
//  DetailViewController.swift
//  TaylorSwiftAlbums
//
//  Created by Lia Manning on 2/22/26.
//

import UIKit

class DetailViewController: UIViewController {
    
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var yearLabel: UILabel!
    @IBOutlet weak var emojiLabel: UILabel!
    @IBOutlet weak var descLabel: UILabel!
    
    
    var album: SwiftAlbum?
    
    override func viewDidLoad() {
        super.viewDidLoad()
            
        guard let album = album else { return }
            
        titleLabel.text = album.title
        yearLabel.text = album.year
        emojiLabel.text = album.emoji
        descLabel.text = album.desc
            
        self.title = album.title
    }
}
