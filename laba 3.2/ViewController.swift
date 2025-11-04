import UIKit

class ViewController: UIViewController, UIPickerViewDelegate, UIPickerViewDataSource {
    
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var moodImageView: UIImageView!
    @IBOutlet weak var moodPicker: UIPickerView!
    @IBOutlet weak var positiveSwitch: UISwitch!
    @IBOutlet weak var showDayButton: UIButton!
    
    let moods = ["Радісний", "Сумний", "Злий", "Розчарований", "Веселий"]
    var selectedMood: String?
    
    
    func updateMoodImage(for mood: String) {
        switch mood {
        case " Радісний":
            moodImageView.image = UIImage(named: "Happy")
        case "Сумний":
            moodImageView.image = UIImage(named: "Sad")
        case "Злий":
            moodImageView.image = UIImage(named: "Angry")
        case "Розчарований":
            moodImageView.image = UIImage(named: "depresion")
        case "Веселий":
            moodImageView.image = UIImage(named: "Happy2")
        default:
            moodImageView.image = nil
        }
    }


    override func viewDidLoad() {
        super.viewDidLoad()
        
        moodPicker.delegate = self
        moodPicker.dataSource = self
        
        selectedMood = moods[0]
        nameLabel.text = "Ваш настрій: \(moods[0])"
        
        showDayButton.setTitle("Показати день", for: .normal)
        showDayButton.setTitleColor(.systemBlue, for: .normal)
    }

    
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return moods.count
    }

    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return moods[row]
    }

    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        selectedMood = moods[row]
        nameLabel.text = "Ваш настрій: \(moods[row])"
        updateMoodImage(for: moods[row])
    }

    
    
    @IBAction func showDayButtonTapped(_ sender: UIButton) {
        let mood = selectedMood ?? "Не вибрано"
        let positive = positiveSwitch.isOn ? "Так" : "Ні"
        
        let message = """
        Ваш настрій сьогодні: \(mood)
        Хочу позитив: \(positive)
        """
        
        let alert = UIAlertController(title: "День збережено", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
