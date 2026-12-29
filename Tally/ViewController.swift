//
//  ViewController.swift
//  Tally
//
//  Created by Hardik on 29/12/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var countCard: UIView!
    
    @IBOutlet weak var countLabel: UILabel!
    
    @IBOutlet weak var minusButton: UIButton!
    
    @IBOutlet weak var plusButton: UIButton!
    
    @IBOutlet weak var resetButton: UIButton!
    
    private var count: Int = 0
    
    private func updateUI(){
        countLabel.text = String(count)
        minusButton.isEnabled = count > 0
        resetButton.isEnabled = count > 0
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        countCard.layer.cornerRadius = 24
        updateUI()
        
    }
    
    
    @IBAction func plusPressed(_ sender: UIButton) {
        
        count += 1
        updateUI()
    }
    
    
    @IBAction func minusPressed(_ sender: UIButton) {
        if count > 0 {
            count -= 1
        }
        updateUI()
    }
    
    @IBAction func resetPressed(_ sender: UIButton) {
        count = 0
        updateUI()
    }
    

}

