
# =====================================================
# M-PESA PDF EXTRACTION SCRIPT
# =====================================================
#
# Goal:
# Extract transaction tables from password-protected
# M-Pesa PDF statements and save them as raw CSV files.
#
# Supports:
# 1. Personal M-Pesa statement
# 2. Business TILL statement
#
# =====================================================

# -------------------------
# IMPORT LIBRARIES
# -------------------------

from pathlib import Path
from getpass import getpass

from pypdf import PdfReader, PdfWriter
import pdfplumber
import pandas as pd


# =====================================================
# EXTRACTION FUNCTION
# =====================================================

def extract_transactions(input_pdf, unlocked_pdf, output_csv):

    # Convert file paths to Path objects
    input_pdf = Path(input_pdf)
    unlocked_pdf = Path(unlocked_pdf)
    output_csv = Path(output_csv)

    # Check that the source PDF exists
    if not input_pdf.is_file():
        raise FileNotFoundError(f"Input PDF not found: {input_pdf}")

    # Create output directories if they don't exist
    unlocked_pdf.parent.mkdir(parents=True, exist_ok=True)
    output_csv.parent.mkdir(parents=True, exist_ok=True)

    # =====================================================
    # STEP 1: UNLOCK THE PDF
    # =====================================================

    print(f"\nUnlocking {input_pdf.name}...")

    reader = PdfReader(str(input_pdf))

    # Request a password only if the PDF is encrypted
    if reader.is_encrypted:

        pdf_password = getpass(
            f"Enter the password for {input_pdf.name}: "
        )

        unlock_success = reader.decrypt(pdf_password)

        if not unlock_success:
            raise ValueError(
                f"Incorrect password for {input_pdf.name}."
            )

    # Create a new unlocked PDF
    writer = PdfWriter()

    for page in reader.pages:
        writer.add_page(page)

    # Save the unlocked PDF
    with unlocked_pdf.open("wb") as output_file:
        writer.write(output_file)

    print("PDF unlocked successfully.")

    # =====================================================
    # STEP 2: EXTRACT TABLE DATA
    # =====================================================

    print("Extracting tables...")

    # Store all extracted transaction rows
    all_rows = []

    with pdfplumber.open(unlocked_pdf) as pdf:

        # Process each page
        for page_number, page in enumerate(pdf.pages, start=1):

            print(f"Processing page {page_number}...")

            table = page.extract_table()

            # Skip pages without tables
            if table is None:
                continue

            # Collect non-empty rows
            for row in table:

                if row and any(cell is not None for cell in row):
                    all_rows.append(row)

    print(f"Rows extracted: {len(all_rows)}")

    # =====================================================
    # STEP 3: CONVERT TO DATAFRAME
    # =====================================================

    df = pd.DataFrame(all_rows)

    print("DataFrame created.")

    # =====================================================
    # STEP 4: SAVE RAW EXTRACTION
    # =====================================================

    df.to_csv(output_csv, index=False)

    print("CSV created successfully.")
    print(f"Saved to: {output_csv}")


# =====================================================
# RUN EXTRACTION FOR BOTH STATEMENTS
# =====================================================

if __name__ == "__main__":

    # Personal M-Pesa statement
    extract_transactions(
        input_pdf="data/raw/mpesa_statement.pdf",
        unlocked_pdf="data/raw/mpesa_statement_unlocked.pdf",
        output_csv="data/processed/mpesa_transactions_raw.csv"
    )

    # Business TILL statement
    extract_transactions(
        input_pdf="data/raw/mpesa_statement_till.pdf",
        unlocked_pdf="data/raw/mpesa_statement_till_unlocked.pdf",
        output_csv="data/processed/mpesa_transactions_till_raw.csv"
    )
