# =====================================================
# M-PESA PDF EXTRACTION SCRIPT
# =====================================================
#
# Goal:
# Read a password-protected M-Pesa PDF statement,
# extract transaction tables,
# and save the result as a CSV file.
#
# =====================================================

# -------------------------
# IMPORT LIBRARIES
# -------------------------

# Used for unlocking password-protected PDFs
from pypdf import PdfReader, PdfWriter

# Used for extracting tables from PDF pages
import pdfplumber

# Used for working with tabular data and creating CSVs
import pandas as pd


# -------------------------
# FILE LOCATIONS
# -------------------------

# Original password-protected PDF
input_pdf = "C:\\Users\\murin\\mpesa-analytics-project\\data\\raw\\mpesa statement copy.pdf"

# Temporary unlocked PDF
# We create this because pdfplumber cannot always work directly
# with encrypted PDFs.
unlocked_pdf = "data/raw/mpesa_statement_unlocked.pdf"

# Final CSV output
output_csv = "data/processed/mpesa_transactions_raw.csv"


# -------------------------
# PDF PASSWORD
# -------------------------

# Replace this with the actual password for your statement
pdf_password = "879940"


# =====================================================
# STEP 1: UNLOCK THE PDF
# =====================================================

print("Unlocking PDF...")

# Open the encrypted PDF
reader = PdfReader(input_pdf)

# Attempt to decrypt it
unlock_success = reader.decrypt(pdf_password)

# If decryption fails, stop execution
if unlock_success == 0:
    raise Exception("Incorrect PDF password.")

# Create a new PDF writer
writer = PdfWriter()

# Copy every page from the encrypted PDF
# into a new unlocked PDF
for page in reader.pages:
    writer.add_page(page)

# Save the unlocked version
with open(unlocked_pdf, "wb") as output_file:
    writer.write(output_file)

print("PDF unlocked successfully.")



# =====================================================
# STEP 2: EXTRACT TABLE DATA
# =====================================================

print("Extracting tables...")

# This list will hold every transaction row
all_rows = []

# Open the unlocked PDF
with pdfplumber.open(unlocked_pdf) as pdf:

    # Loop through each page
    for page_number, page in enumerate(pdf.pages, start=1):

        print(f"Processing page {page_number}...")

        # Attempt to find a table on this page
        table = page.extract_table()

        # Skip pages with no table
        if table is None:
            continue

        # Add every row to our master list
        for row in table:

            # Skip completely empty rows
            if row and any(cell is not None for cell in row):
                all_rows.append(row)

print(f"Rows extracted: {len(all_rows)}")


# =====================================================
# STEP 3: CONVERT TO DATAFRAME
# =====================================================

# DataFrame = pandas table
df = pd.DataFrame(all_rows)

print("DataFrame created.")


# =====================================================
# STEP 4: SAVE RAW EXTRACTION
# =====================================================

# We are NOT cleaning anything yet.
# This is our raw extraction output.

df.to_csv(output_csv, index=False)

print("CSV created successfully.")
print(f"Saved to: {output_csv}")