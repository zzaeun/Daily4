//
//  ViewController.swift
//  Daily4
//
//  Created by 이정은 on 8/17/25.
//

import UIKit

class ViewController: UIViewController, AddTodoDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {

    @IBOutlet weak var backgroundImage: UIImageView!
    @IBOutlet weak var collectionView: UICollectionView!
    var dailyTasks: [String] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        backgroundImage.image = UIImage(named: "background")
        backgroundImage.contentMode = .scaleAspectFill
        
        collectionView.dataSource = self
        collectionView.delegate = self
        
        // 배경을 투명하게 해서 내가 설정한 이미지 보이게
        collectionView.backgroundColor = .clear
        
        // 컬렉션 뷰 레이아웃 설정
        let layout = UICollectionViewFlowLayout()
        layout.minimumInteritemSpacing = 10 // 카드 사이의 가로 간격
        layout.minimumLineSpacing = 10      // 카드 사이의 세로 간격
        layout.sectionInset = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
        collectionView.collectionViewLayout = layout
        }

    @IBAction func addWriteButton(_ sender: Any) {
        // 1. 스토리보드에서 'addWriteViewController'화면 찾기
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let addWVC = storyboard.instantiateViewController(withIdentifier: "addWriteViewController") as? addWriteViewController {
            
            // 2. addWVC의 대리자를 ViewController 자신으로 설정
            addWVC.delegate = self
            
            // 3. addWVC를 화면에 띄움
            present(addWVC, animated: true)
        }
    }
    
    // 컬렉션 뷰에 몇 개의 카드를 보여줄지
        func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
            return dailyTasks.count
        }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath)
        
        // 카드 디자인
        cell.backgroundColor = .red
        cell.layer.cornerRadius = 20
        
        // 셀에 라벨이 이미 존재하면 업데이트, 없으면 추가
        var label: UILabel
        if let existingLabel = cell.contentView.subviews.first(where: { $0 is UILabel }) as? UILabel {
            label = existingLabel
        } else {
            label = UILabel(frame: cell.bounds.insetBy(dx: 10, dy: 10))
            label.numberOfLines = 0
            label.textAlignment = .center
            cell.contentView.addSubview(label)
        }
        label.text = dailyTasks[indexPath.item]
        
        return cell
    }
    
    
    // 각 카드 크기 설정
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let padding: CGFloat = 10
        let cellWidth = (collectionView.bounds.width - padding * 3) / 2
        return CGSize(width: cellWidth, height: 60)
    }
    
    func didSaveText(_ text: String) {
        dailyTasks.append(text)
        collectionView.reloadData()  // 새로운 다짐이 추가된 것을 테이블 뷰에 알려주고 생성되게
    }
}

