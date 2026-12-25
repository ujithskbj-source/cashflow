# Cyrox Cash Flow: how to use it

The cash flow management system for Cyrox Natural Extract (Pvt) Ltd. It tracks money in hand (bank accounts and cash, with the date and time each balance was checked), customer invoices, supplier bills, short-term loans (STL) and loans, and shows what will come in, what must go out, and whether a payment can be made on a given date. All amounts are in LKR.

## Opening it
- **Link:** https://ujithskbj-source.github.io/cashflow/ (works in Chrome or Edge, on the PC and the phone).
- **PC:** double-click **Add desktop shortcut.cmd** in this folder once. It puts a **Cyrox Cash Flow** shortcut on the desktop that opens the system in its own Edge window.
- **Phone:** open the link in Chrome › ⋮ menu › **Install app** (or **Add to Home screen**). On an iPhone, open it in Safari › Share › **Add to Home Screen**.

## Signing in
- Use the **same username (email) and password as Cashbook**. Both apps use the same cloud account.
- It asks for the password each time the app window or browser is opened. **Sign out** is at the bottom of the left menu (on a phone: **+ New › Sign out**).
- **Forgot password?** on the sign-in screen emails you a link to set a new one. The new password then works for Cashbook too.

## Users and access
- **You are always the administrator.** Your account is written into the app and into the security rules, so nobody else can manage users, backups or restores.
- **Add a user:** **Users and access** in the left menu (on a phone: **+ New › Users and access**) › **+ Add user**. Enter their name and email and choose:
  - **View only**: sees every page and figure, can't change anything (for example the Managing Director).
  - **Can edit everything**: can add and change all records, but not users or backups.
  - **Custom**: sees everything, and can edit only the sections you tick (Bank and cash, To receive, To pay, Short-term loans, Loans).
- **Give them a sign-in:** new accounts can't sign themselves up (that is switched off in Firebase on purpose). Open **Firebase › Authentication › Users** (https://console.firebase.google.com/project/cashbook-79cae/authentication/users, signed in with your own Google account), press **Add user**, and enter their email with a temporary password. Then send them the link; on the sign-in screen they type their email and press **Forgot password?** to choose their own password.
- **Change or stop access:** **Edit** next to the user. **Switched off** or **Delete** takes effect at once, even if they are signed in.
- The security rules enforce all of this on Google's side, not only in the app: a view-only user can't change a record even with technical tricks.
- Their sign-in also opens Cashbook, but they only ever see their own (empty) Cashbook, never yours.

## System Management
**System Management** is in the left menu, between **Cash flow report** and **Users and access** (on a phone: **+ New › System Management**). It has three lists: **Customers**, **Suppliers** and **Categories**.
- **Create:** open the list and press **+ Add customer**, **+ Add supplier** or **+ Add category**. Names you type on an invoice or bill are added by themselves.
- **Edit:** press **Edit** next to the name. If you change a name, the saved invoices, bills and customers that use it get the new name too. Amounts, due dates and payments stay as they are.
- **Nature of Supply:** on a supplier, what they supply (for example packaging or transport). It shows in the Suppliers list and in the suggestions on a bill, and the search finds it.
- **Credit days:** a customer has them per category, a supplier has one number that fills in the due date of new bills, and a category can have usual days for customers without their own.
- **Delete:** the button is there only when nothing uses the name. **Undo** appears for a few seconds.
- The same name cannot be added twice, even if it is typed a little differently.
- The administrator and users who can edit everything can change these lists. Everyone else can only view them.


- **Customer:** start typing and saved names appear below. Click a name, or use the arrow keys and press Enter, to confirm it. A name that is not saved yet has its own line, **+ New customer**. The supplier field on a bill works the same way.
- **Category** comes after the customer on a sales invoice. Choose one from the list, or **+ New category** to type a new one. It is saved with the invoice, shown in the list, searchable, and in the CSV export.
- **Due date** fills in by itself from the invoice date, the customer and the category. You can always change it, and your date is kept. The note under the field says where the days came from.
- **Expected payment date** on a sales invoice fills in from the due date and follows it. Enter another date (a cheque date or a promised date) and yours is kept, even if the due date changes later. The forecast and the overdue status use this date.
- The days come from, in this order: the credit period agreed for the customer and category, then the category's usual credit days, then the customer's last invoice, then other customers in the same category if they all have the same days.
- Customers and their credit days are kept in **System Management** (**To receive › Customers** opens the same list). Changed credit days apply to new invoices only.
- **Duplicates are blocked:** an invoice number can be saved only once (INV-1001 and inv 1001 count as the same), and so can an invoice without a number for the same customer, date and amount. Supplier bills are checked per supplier. If only the customer, date and amount match but the numbers differ, the form warns and lets you save.
- Customer names and credit terms are private records in your cloud account. Never put them in these files: this repository is public.

## Bank balances and money received: each amount counted once
The bank balance is always the figure you saw at the bank. Marking an invoice received does **not** add to it unless you choose that, so the same money is never added twice to **Money in hand**. While money is already in the bank balance but its invoice is still open, the forecast would count it twice, so the app helps you close that gap:
- **Updating a balance:** if an account went up (or down), the form lists the open invoices (or bills), with matching amounts first. Tick the ones the money was for. They are marked received (or paid) as already in this balance.
- **Dashboard:** if a balance went up and no invoice is marked for it, **Needs attention** shows it. **Which invoice?** marks the invoice, and **Not an invoice** is for anything else, such as an STL drawdown.
- **Money received / Payment made:** choose the account, then either **already in this balance** (you entered the balance after the money came in) or **Add it to the balance** (it came in after your last balance check). If you later remove that receipt from the invoice, the balance is changed back, unless the balance has been updated since.

## Your data
- Every change is saved in your cloud account straight away (Google Firebase, project **cashbook-79cae**, the one Cashbook uses). Sign in on any day, on any device, and your records are there. The left menu shows **Saved in the cloud**.
- Offline, you keep working: changes stay on the device and upload when the connection is back.
- The records are stored at `companies/cyrox/records/…`, separate from Cashbook's books, and the users you allow are listed at `companies/cyrox/members/…`. The security rules (`firestore.rules`) decide who can read or change them.

## Backups
- **Automatic, every 2 minutes (PC):** **Backup and restore › Choose backup folder**, pick **H: › My Drive › Cash Flow Backups** and allow it. While the system is open on the PC, it saves `CashFlow-backup-latest.json` and one file per day (the last 60 days are kept) whenever something changed. Google Drive uploads them. After the PC restarts, the browser may ask once to allow the folder again: choose **Allow on every visit**.
- **By hand:** **Backup and restore › Download backup file**.
- **Restore:** **Backup and restore › Restore from a backup**, pick a file, then **Add to my records** (keeps everything you have and adds what is only in the file) or **Replace my records** (makes your records exactly the file, on every device).

## Updating the app
The app is hosted on GitHub Pages from the repository `ujithskbj-source/cashflow`. After changing files, change `CACHE` in `sw.js` (for example to `cyrox-cashflow-2`), then in PowerShell in this folder:

```
git add -A
git commit -m "Update cash flow"
git push
```

GitHub Pages republishes within a minute or two, and open apps pick up the new version the next time they open online.

## Firebase security rules
`firestore.rules` holds the rules for the whole Firebase project: Cashbook's rule and the cash flow rule. If you ever change the rules in the Firebase console, paste all of this file, so neither app is locked out.

## Files
- `index.html`: the whole app (screens, calculations, sign-in, cloud saving, backups)
- `firebase-config.js`: the Firebase project settings (not secret; the security rules protect the data)
- `vendor/`: the Firebase library, the same one Cashbook uses
- `sw.js`, `manifest.webmanifest`, `icons/`: offline use and installing as an app
- `cyrox-logo.jpg`, `divine-extracts-logo.png`, `cashflow.ico`: logos and the desktop icon
- `Add desktop shortcut.cmd`: creates or updates the desktop shortcut
- `firestore.rules`: the security rules to paste into Firebase
