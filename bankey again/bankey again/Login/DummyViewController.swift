//
//  DummyViewController.swift
//  bankey again
//
//  Created by lakshay sharma on 18/01/25.
//

import UIKit

protocol DummyViewControllerDelegate: AnyObject {
    func didLogOut()
}

class DummyViewController:UIViewController {
    
    let stackView = UIStackView()
    let label = UILabel()
    let logOutButton = UIButton(type: .system)
    
    weak var delegate : DummyViewControllerDelegate?
    
    override func viewDidLoad(){
        super.viewDidLoad()
        
        style()
        layout()
    }
}

extension DummyViewController{
    func style(){
        
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 20
        
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Welcome"
        label.textAlignment = .center
        label.font = UIFont.preferredFont(forTextStyle: .title1)
        
        logOutButton.translatesAutoresizingMaskIntoConstraints = false
        logOutButton.setTitle("logOut", for: [])
        logOutButton.configuration = .filled()
        logOutButton.backgroundColor = .systemBlue
        logOutButton.addTarget(self, action: #selector(logOutPressed), for: .primaryActionTriggered)
    }
    func layout(){
        stackView.addArrangedSubview(label)
        stackView.addArrangedSubview(logOutButton)
        view.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
}

extension DummyViewController{
    @objc func logOutPressed(_ sender : UIButton){
        delegate?.didLogOut()
    }
}


