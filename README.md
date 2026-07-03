# 📄 README.md for GitHub

```markdown
# ⚡ Flash Folder – Fast & Reliable File Manager

**Flash Folder** is a lightweight, high-speed batch-based file management tool for Windows. Built by **Pc Baaz**, it simplifies copying, moving, and deleting multiple folders with incredible speed and reliability.

![Flash Folder Screenshot](https://img.shields.io/badge/Windows-0078D6?style=for-the-badge&logo=windows&logoColor=white)
![Version](https://img.shields.io/badge/Version-1.0-red?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

---

## 🚀 Features

- ✅ **Multi-threaded Copy Engine** – Uses 16 parallel threads (`/MT:16`) to dramatically speed up file transfers, especially for folders with many small files.
- ✅ **Resume on Interruption** – If the operation is interrupted, it automatically continues from where it stopped (`/Z` flag).
- ✅ **Batch Folder Selection** – Select multiple folders at once using a graphical folder picker – no typing required.
- ✅ **Admin Mode Ready** – Automatically requests administrator privileges when needed.
- ✅ **Three Core Functions** – Copy, Move, and Delete folders with ease.
- ✅ **Clean Progress Reporting** – Shows the number of folders processed and total time taken after each operation.
- ✅ **Custom Branding** – Designed for **Pc Baaz** YouTube channel with a professional red-themed interface.

---

## 📸 Screenshot

```
============================================
           FLASH FOLDER
        Pc Baaz - YouTube Channel
     https://www.youtube.com/pcbaaz
============================================

   1. Copy
   2. Move
   3. Delete
   4. Exit

============================================
Choose (1-4):
```

---

## 🛠️ How It Works

| Feature | How It Works |
|---------|--------------|
| **Speed** | Uses `robocopy` with 16 threads (`/MT:16`) for parallel file copying. |
| **Reliability** | The `/Z` flag enables resumable copying – no more restarting from scratch. |
| **Batch Selection** | PowerShell-powered folder picker lets you select multiple folders with a few clicks. |
| **Admin Mode** | Automatically elevates to administrator privileges when running on protected folders. |

---

## 📦 Installation

### Option 1: Run the `.bat` File (Source Code)
1. Download `Flash Folder.bat`.
2. Right-click and select **Run as administrator** (recommended).
3. Follow the on-screen menu.

### Option 2: Run the `.exe` File (Compiled Version)
1. Download `Flash Folder.exe` from the **Releases** section.
2. Double-click to run – no installation required.
3. The program will automatically request admin privileges.

---

## 🎯 How to Use

1. **Launch** the program (as administrator).
2. **Choose** an option:
   - `1` – Copy folders
   - `2` – Move folders
   - `3` – Delete folders
   - `4` – Exit
3. **Select** folders using the graphical folder picker.
4. **Select** the destination folder (for Copy/Move operations).
5. **Wait** for the operation to complete – progress is shown in real-time.
6. **View** the summary report with folder count and total time.

---

## 💡 Why Flash Folder is Faster

| Method | Speed |
|--------|-------|
| **Windows File Explorer** | Single-threaded – copies files one by one. |
| **Flash Folder** | 16-thread parallel copying – significantly faster, especially for folders with many small files. |

**Benchmark Example:**
- **14 GB, 8000 files** – Flash Folder completed in **1 minute 5 seconds** vs. **1 minute 25 seconds** with File Explorer.

---

## ⚠️ Notes

- **Antivirus Alert**: Some antivirus software may flag the `.exe` file as a false positive. This is common for batch-to-exe converters. The tool is completely safe and open-source – you can inspect the source code.
- **System Requirements**: Windows 7 or later, PowerShell (pre-installed on all Windows systems).
- **SSD vs. HDD**: Speed improvements are most noticeable on SSDs, but HDDs also benefit from multi-threaded copying.

---

## 🧑‍💻 For Developers

You can modify the source code (`Flash Folder.bat`) to customize:

- **Colors**: Change `color 0C` to any color code (e.g., `0A` for green, `0B` for cyan).
- **Threads**: Adjust `/MT:16` to `/MT:32` or `/MT:64` for even faster performance (SSD recommended).
- **Branding**: Update the YouTube channel name and link in the header.

### Color Codes

| Code | Color |
|------|-------|
| `0C` | Red (default) |
| `0A` | Green |
| `0B` | Cyan |
| `0E` | Yellow |

---

## 📺 About Pc Baaz

**Flash Folder** was created for the **Pc Baaz** YouTube channel – your source for tech tips, tutorials, and useful Windows tools.

🔗 **YouTube:** [youtube.com/pcbaaz](https://www.youtube.com/pcbaaz)

---

## 📜 License

This project is licensed under the **MIT License** – feel free to use, modify, and share it.

---

## 🤝 Contributing

Found a bug or have a suggestion? Open an **Issue** or submit a **Pull Request**!

---

## ❤️ Support

If you find this tool useful, consider:
- ⭐ Starring the repository
- 🎬 Subscribing to [Pc Baaz](https://www.youtube.com/pcbaaz) on YouTube
- 📢 Sharing it with your friends and colleagues

---

**Built with ❤️ by Pc Baaz – Speed. Simplicity. Reliability.**
```

---

## 🖼️ GitHub Repository Structure

```
Flash-Folder/
├── Flash Folder.bat          # Source code
├── Flash Folder.exe          # Compiled version (optional)
├── README.md                 # This file
├── LICENSE                   # MIT License
└── icon.ico                  # Custom icon (optional)
```

---

## 🎯 How to Add to GitHub

1. Create a new repository on GitHub.
2. Upload the `Flash Folder.bat` file.
3. Create a `README.md` file and paste the content above.
4. (Optional) Add a license and icon.
5. Push to GitHub.

---

**Now your tool is ready for the world! 🌍**
