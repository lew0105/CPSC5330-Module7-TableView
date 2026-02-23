//
//  BallparksViewController.swift
//  Ballparks
//
//  Created by user289249 on 2/22/26.
//

import UIKit

final class BallparksViewController: UIViewController {

    private var tableView: UITableView? {
        view.subviews.first { $0 is UITableView } as? UITableView
    }

    private var ballparks: [Ballpark] = [
        Ballpark(name: "Truist Park", team: "ATL", city: "Atlanta", state: "GA", opened: 2017, capacity: 41084),
        Ballpark(name: "Wrigley Field", team: "CHC", city: "Chicago", state: "IL", opened: 1914, capacity: 41649),
        Ballpark(name: "Yankee Stadium", team: "NYY", city: "New York", state: "NY", opened: 2009, capacity: 46537),
        Ballpark(name: "Fenway Park", team: "BOS", city: "Boston", state: "MA", opened: 1912, capacity: 37755),
        Ballpark(name: "Dodger Stadium", team: "LAD", city: "Los Angeles", state: "CA", opened: 1962, capacity: 56000),
        Ballpark(name: "Oracle Park", team: "SFG", city: "San Francisco", state: "CA", opened: 2000, capacity: 41915),
        Ballpark(name: "T-Mobile Park", team: "SEA", city: "Seattle", state: "WA", opened: 1999, capacity: 47929),
        Ballpark(name: "Minute Maid Park", team: "HOU", city: "Houston", state: "TX", opened: 2000, capacity: 41168),
        Ballpark(name: "Busch Stadium", team: "STL", city: "St. Louis", state: "MO", opened: 2006, capacity: 45494),
        Ballpark(name: "Coors Field", team: "COL", city: "Denver", state: "CO", opened: 1995, capacity: 50398)
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Ballparks"

        guard let tableView = tableView else {
            fatalError("TableView not found.")
        }

        tableView.dataSource = self
        tableView.delegate = self
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard segue.identifier == "ShowBallparkDetail",
              let indexPath = tableView?.indexPathForSelectedRow else {
            return
        }

        let selected = ballparks[indexPath.row]

        // If destination is embedded in a Navigation Controller
        if let nav = segue.destination as? UINavigationController,
           let detailVC = nav.topViewController as? BallparkDetailViewController {
            detailVC.ballpark = selected
            print("Passing to nav detail:", selected.name)
            return
        }

        // Normal case
        if let detailVC = segue.destination as? BallparkDetailViewController {
            detailVC.ballpark = selected
            print("Passing to detail:", selected.name)
        } else {
            print("Destination was not BallparkDetailViewController. It was:", type(of: segue.destination))
        }
    }
}

extension BallparksViewController: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        ballparks.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "BallparkCell", for: indexPath)
        let park = ballparks[indexPath.row]

        var content = cell.defaultContentConfiguration()
        content.text = park.name
        content.secondaryText = park.location
        cell.contentConfiguration = content

        cell.accessoryType = .disclosureIndicator
        return cell
    }
}
