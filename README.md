# 🛒 Shopping Management System

A **microprocessor-based Shopping Management System** developed in **x86 Assembly Language (MASM)** as part of the **Computer Organization & Architecture (COA) Project 2.0**. The application provides a simple command-line interface that allows users to browse products, purchase multiple items, calculate the total bill, and complete the checkout process.

---

# 📖 Overview

The Shopping Management System is designed to demonstrate the practical application of Assembly Language programming through a real-world shopping scenario. It enables users to:

* Browse a catalog of available products
* Select items using a numeric menu
* Specify the quantity for each product
* Automatically calculate the total purchase amount
* Continue shopping or proceed to checkout

---

# 🛍️ Product Catalog

| ID | Product               | Price (BDT) |
| -- | --------------------- | ----------: |
| 1  | Casual Shirt (Male)   |         700 |
| 2  | Formal Shirt (Male)   |         800 |
| 3  | Men's Pant            |        1000 |
| 4  | Men's Shoes           |        1500 |
| 5  | Casual Shirt (Female) |         700 |
| 6  | Women's Pant          |        1000 |
| 7  | Women's Shoes         |        1500 |
| 8  | Panjabi               |         900 |
| 9  | Kurti                 |         800 |

---

# 💻 System Requirements

* **Assembler:** Microsoft Macro Assembler (MASM) or any compatible x86 assembler
* **Platform:** DOSBox (Recommended) or any x86 emulator
* **Operating System:** DOS, Windows, or DOSBox on Linux/macOS
* **Memory Requirement:** Minimum 64 KB RAM

---

# 🚀 Getting Started

## Using DOSBox (Recommended)

### 1. Install DOSBox

Download and install DOSBox on your system.

### 2. Mount the Project Directory

```bash
mount c /path/to/your/project
```

### 3. Switch to the Mounted Drive

```bash
c:
```

### 4. Assemble the Source Code

```bash
masm shopping.asm;
```

### 5. Link the Object File

```bash
link shopping.obj;
```

### 6. Run the Program

```bash
shopping.exe
```

---

## Using MASM on Windows

1. Open **Command Prompt**.
2. Navigate to the project directory.

Run the following commands:

```bash
masm shopping.asm;
link shopping.obj;
shopping.exe
```

---

# 📖 How to Use

1. Launch the program.
2. Browse the product list displayed on the screen.
3. Select an item by entering its corresponding number (1–9).
4. Enter the desired quantity.
5. Choose whether to continue shopping or proceed to checkout.
6. The program calculates and displays the final bill.

---

# ✨ Features

* User-friendly command-line interface
* Product selection through numeric menu
* Quantity-based purchasing
* Automatic bill calculation
* Running total for multiple purchases
* Continue shopping functionality
* Input validation
* Error handling for invalid selections
* Well-formatted output display

---

# 📂 Project Structure

```text
shopping-management-system/
│
├── shopping.asm      # Main Assembly source code
├── README.md         # Project documentation
└── shopping.exe      # Executable file (generated after compilation)
```

---

# 🔧 Technical Highlights

* **Programming Language:** x86 Assembly Language (MASM)
* **Memory Model:** `.MODEL SMALL`
* **Stack Size:** `100H`
* **Architecture:** 16-bit x86
* **Execution Environment:** DOS / DOSBox

### Core Procedures

* **READ_NUMBER** – Reads and validates numeric user input.
* **PRINT_NUMBER** – Displays calculated numeric values.
* **Menu Controller** – Handles navigation and item selection.
* **Billing Module** – Calculates subtotals and the final total.
* **Checkout Module** – Displays the total amount and exits the program.

---

# ⚠️ Notes

* All prices are displayed in **Bangladeshi Taka (BDT)**.
* Maximum supported quantity is **65,535** (16-bit unsigned integer limit).
* Press **Enter** after every input.
* Invalid input will prompt an error message and request a valid value.
* The application continues until the user chooses to checkout.

---

# 🛡️ Error Handling

The program performs validation for:

* Invalid product selection
* Non-numeric input
* Invalid quantity
* Incorrect menu option during checkout

---

# 📚 Learning Outcomes

This project demonstrates the implementation of several fundamental concepts in Assembly Language programming, including:

* x86 Assembly Language programming
* Memory segmentation
* DOS interrupt-based input/output
* Conditional branching and looping
* Procedure implementation
* Arithmetic operations
* User input validation
* Menu-driven program design

---

# 👨‍💻 Developer

**Rasel Sheikh**

Department of Computer Science & Engineering (CSE)

Green University of Bangladesh

---

# 🎓 Academic Information

* **Course:** Computer Organization & Architecture (COA)
* **Project:** COA Project 2.0
* **Language:** x86 Assembly Language (MASM)

---

# 📄 License

This project has been developed solely for **educational and academic purposes** as part of the Computer Organization & Architecture course. It is intended to demonstrate Assembly Language programming concepts and is free to use for learning and reference.
