//
//  addWriteViewController.swift
//  Daily4
//
//  Created by 이정은 on 8/18/25.
//

import UIKit

protocol AddTodoDelegate: AnyObject {
    func didSaveText(_ text: String)
}

class addWriteViewController: UIViewController {
    
    @IBOutlet weak var contentWrite: UITextView!
    
    // 데이터 전달받을 객체 (ViewController)
    weak var delegate: AddTodoDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    @IBAction func saveButton(_ sender: Any) {
        // 1. textView에 입력된 글자 가져옴
        guard let text = contentWrite.text, !text.isEmpty else {
            return
        }
        
        // 2. delegate(대리자)를 통해 저장한 내용 전달
        delegate?.didSaveText(text)
        
        // 3. 이전 화면으로 돌아감
        dismiss(animated: true)
    }
}
