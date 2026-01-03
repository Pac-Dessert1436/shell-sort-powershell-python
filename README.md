# Shell Sort Using PowerShell and Python

![](screenshot.png)

## Description
This project implements the Shell Sort algorithm using PowerShell and Python. Shell Sort is an in-place comparison sort which is a generalization of insertion sort that allows the exchange of items that are far apart. The method starts by sorting pairs of elements far apart from each other, then progressively reducing the gap between elements to be compared.

Note that this project requires PowerShell 7.0 or later, since it uses PowerShell's built-in features for GUI development. PowerShell scripts cannot be executed directly for security reasons, and therefore Visual Studio Code (VS Code) is recommended as the development environment, with PowerShell extension required to run the project.

## Installation & Usage
1. Clone the repository and navigate to the project directory:
   ```bash
   git clone https://github.com/Pac-Dessert1436/shell-sort-powershell-python.git
   cd shell-sort-powershell-python
   ```
2. Install the PowerShell extension for VS Code.
3. Install [Python 3.11+](https://www.python.org/downloads/) if you haven't already.
4. With the PowerShell extension installed, click the "Run" button in VS Code to execute the PowerShell script.
5. The GUI window will open. Enter an array of integers (separated by commas) in the input field, then click the "Sort" button to sort the array using Shell Sort. The sorted array will be displayed in the output label below the input field.
6. The project also includes a **Python version** of Shell Sort for comparison purposes and similar functionality. You can run the Python script using the following command:
   ```bash
   python shell_sort.py
   ```

## License
This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.