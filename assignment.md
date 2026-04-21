# Assignment Summary

You are hired by a company and asked to integrate platform security onto their ARM-based system. Your work has three goals: establish a working root of trust in an emulated test environment, secure the local storage of the test environment, and write a short report that explains the process and demonstrates the protections you added.

> Group size: 3 students

## What You Need To Do

You are given a set of files to carry out your evaluation. Your tasks are to assess the platform and enable root of trust, enable platform encryption, and prepare a report. You can download the assignment bootstrapping scripts, that is, the Docker setup scripts, and the required files for the emulated test environment from the following link: assignment1.zip. Using the provided Docker container is recommended, but not required.

### Part 1: Establish a Root of Trust

1. Boot the given platform by loading the Docker image and emulating the platform with QEMU.
2. You may find the helper script run_qemu.sh useful, but you will need to edit it as you continue with the assignment.
3. Familiarize yourself with the files delivered in the assignmentfiles_include directory, Docker, the QEMU command line, and U-Boot, an open-source bootloader.
4. Configure the emulated platform to boot the supplied signed ArchLinux image in the archlinux_fit.itb file in Verified Boot mode, with the corresponding devicetree file. See the U-Boot Verified Boot documentation for reference: https://docs.u-boot.org/en/latest/usage/fit/verified-boot.html#u-boot-verified-boot.
5. Assess the security of the platform and determine whether the root of trust has been set up correctly. Are there any limiting constraints for the security of this QEMU platform? Is it possible to bypass the root of trust within the constraints of this assignment, that is, using QEMU emulation and passing parameters via the command line?

### Part 2: Configure Full-Disk Encryption

1. Assess the current status of the platform with respect to file-system data protection.
2. Configure the encrypted disk image encrypted_filesystem.img to support full-disk encryption exclusively with the given keyfile new.key.
3. Remove any other keys associated with the disk image; you may find the file default.key relevant.
4. Ensure that the disk image can be unlocked with the following two methods:
   - a passphrase
   - an external keyfile passed as a command-line parameter to QEMU
5. For relevant information and references, you can use the ArchLinux wiki page on dm-crypt: https://wiki.archlinux.org/title/Dm-crypt/Encrypting_an_entire_system.
6. The assignment zip file also includes assignment_faq.md, which lists additional helpful links.

### Part 3: Reporting

Write a report of up to 2 pages, in PDF format, for example report-teamXX.pdf, detailing the process you followed to establish Verified Boot and system encryption.

Include the following information:

- Initial security assessment of the platform before any modifications were made. Keep this to 1-2 paragraphs maximum.
- Brief description of the modifications you made to enable Verified Boot. Include relevant details about modified boot variables, files, or specific commands you used. You may use screenshots or images to illustrate your points.
- Your assessment of the limitations of this emulated platform, as requested in Part 1.3. Keep this to 1-2 paragraphs maximum.
- Your assessment of the level of file-system data protection before your modifications, related to disk encryption.
- A description and/or diagram that details the security features you integrated on your platform, such as key chaining.
- As a general guideline, one page of the report should cover one part of the assignment. Any pages beyond the 2-page limit will not be considered for marking.

## Submission Procedure

We expect one submission per group consisting of the following:

- Compress the file(s) containing your system modifications from Parts 1 and 2 into a zip archive and upload them to your OneDrive.
- Share the archive with Mihai (m.ordean@bham.ac.uk) and Carl (cpq409@student.bham.ac.uk).
- Append the shared link to your PDF report in the following format:

  link to OneDrive assignment2-kwsgMvJM8R: https://link_to_your_onedrive_file.zip

- We will use automated tools to search and retrieve your OneDrive files, so it is important that you include the surrounding text exactly as shown before the https link.
- Submit your Part 3 report to the Canvas assignment page as a PDF. The PDF should include the link to your OneDrive file as described above.
- Make sure the report contains your names and optionally your email address, but no other information such as a student ID.