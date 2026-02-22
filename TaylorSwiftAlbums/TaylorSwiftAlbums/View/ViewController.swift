//
//  ViewController.swift
//  TaylorSwiftAlbums
//
//  Created by Lia Manning on 2/22/26.
//

import UIKit

class ViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
 
    @IBOutlet weak var tableView: UITableView!
    
    var albums = [
        SwiftAlbum("Taylor Swift (Debut)", "2006", "🦋", "Teenage country roots with diary-style songwriting."),
        SwiftAlbum("Fearless", "2008", "💛", "Country-pop love stories and fairy tale vibes."),
        SwiftAlbum("Red", "2012", "🧣", "A messy, emotional breakup album about intense love."),
        SwiftAlbum("1989", "2014", "🕶️", "Her full pop reinvention with city energy."),
        SwiftAlbum("Reputation", "2017", "🐍", "Dark electro-pop revenge era."),
        SwiftAlbum("Lover", "2019", "💕", "Soft pastel romance and self-acceptance."),
        SwiftAlbum("Folklore", "2020", "🌲", "Indie folk storytelling in isolation."),
        SwiftAlbum("Evermore", "2020", "🍂", "Folklore’s moodier sister album."),
        SwiftAlbum("Midnights", "2022", "🌙", "Late-night anxieties and self-reflection."),
        SwiftAlbum("The Tortured Poets Department", "2024", "🖋️", "Melancholy poetry about heartbreak."),
        SwiftAlbum("The Life of a Showgirl", "2025", "🎤", "A theatrical pop era about fame and performance.")
    ]
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return albums.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell1", for: indexPath)
        var content = cell.defaultContentConfiguration()
        content.text = albums[indexPath.row].title
        content.secondaryText = albums[indexPath.row].year
        cell.contentConfiguration = content
        return cell
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        
        if segue.identifier == "showAlbumDetail",
           let destination = segue.destination as? DetailViewController,
           let cell = sender as? UITableViewCell,
           let indexPath = tableView.indexPath(for: cell) {
            
            destination.album = albums[indexPath.row]
        }
    }
    

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.

    }


}

