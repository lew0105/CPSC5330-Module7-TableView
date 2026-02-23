//
//  BallparkDetailViewController.swift
//  Ballparks
//
//  Created by user289249 on 2/22/26.
//

import UIKit

final class BallparkDetailViewController: UIViewController {

    var ballpark: Ballpark?

    // IMPORTANT: Detail screen has ONE UILabel with Tag = 999
    private var detailsLabel: UILabel? {
        view.viewWithTag(999) as? UILabel
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Details"


        guard let label = detailsLabel else {
            // If you still see the storyboard placeholder, your class isn't set on this scene.
            print("❌ detailsLabel not found (Tag 999 missing or wrong).")
            return
        }

        label.numberOfLines = 0
        label.textAlignment = .left

        guard let park = ballpark else {
            label.text = "No ballpark selected (ballpark is nil)."
            return
        }

        label.text =
        """
        \(park.name)

        Team: \(park.team)
        Location: \(park.location)
        Opened: \(park.opened)
        Capacity: \(park.capacityText)
        """
    }
}
