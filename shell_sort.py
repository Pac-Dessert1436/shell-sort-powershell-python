import tkinter as tk
from tkinter import messagebox


def shell_sort(arr: list[int]) -> list[int]:
    """
    Sort an array of integers in ascending order using the Shell Sort algorithm.

    Parameters:
        arr (list[int]): The array of integers to be sorted.

    Returns:
        list[int]: A new sorted array (original array remains unchanged).
    """
    # Copy the input array to avoid modifying the original array
    sorted_arr = arr.copy()
    n = len(sorted_arr)
    gap = n // 2

    # Shell Sort core logic
    while gap > 0:
        # Perform insertion sort on each gap-sized subarray
        for i in range(gap, n):
            temp = sorted_arr[i]
            j = i

            # Insertion sort within the gap-sized subarray
            while j >= gap and sorted_arr[j - gap] > temp:
                sorted_arr[j] = sorted_arr[j - gap]
                j -= gap

            sorted_arr[j] = temp

        # Reduce the gap value for the next iteration
        gap = gap // 2

    return sorted_arr


def handle_sort() -> None:
    """Handle the sort button click event."""
    try:
        # Clear previous output
        output_text.set("")
        # Get input and split into parts
        input_str = input_text.get().strip()
        if not input_str:
            messagebox.showerror("Error", "Please enter some numbers!")
            return
        
        # Convert input to integers
        str_parts = [part.strip() for part in input_str.split(',')]
        input_array = [int(part) for part in str_parts if part]

        # Perform shell sort and display results
        sorted_array = shell_sort(input_array)
        output_text.set(f"Sorted Array: {', '.join(map(str, sorted_array))}")
    except ValueError:
        messagebox.showerror(
            "Error", "Please enter only integers separated by commas!")
    except Exception as e:
        messagebox.showerror("Error", f"An unexpected error occurred: {e}")


# Main execution block
if __name__ == "__main__":
    # Create the main window
    window = tk.Tk()
    window.title("Shell Sort with Python")
    window.geometry("400x200")
    window.resizable(False, False)

    # Create a frame for better organization
    frame = tk.Frame(window)
    frame.pack(padx=20, pady=20, fill=tk.BOTH, expand=True)

    # Create input label
    input_label = tk.Label(
        frame, text="Enter an array of integers (separated by commas):")
    input_label.pack(anchor=tk.W, pady=(0, 10))

    # Create input text box
    input_text = tk.StringVar()
    input_entry = tk.Entry(frame, textvariable=input_text, width=50)
    input_entry.pack(pady=(0, 10))

    # Create sort button
    sort_button = tk.Button(frame, text="Sort", command=handle_sort, width=10)
    sort_button.pack()

    # Create output label
    output_text = tk.StringVar()
    output_label = tk.Label(frame, textvariable=output_text)
    output_label.pack(anchor=tk.W, pady=(15, 0))

    # Run the GUI event loop
    window.mainloop()
